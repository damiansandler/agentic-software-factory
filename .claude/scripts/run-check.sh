#!/usr/bin/env bash
# Runs the project's full check, one at a time on this repository, and not again on code that
# already passed it.
#
#   bash .claude/scripts/run-check.sh <the check command>
#   FRESH=1            runs it even if this code already passed
#   RUN_CHECK_WAIT=60  seconds to wait for the turn (20 minutes by default)
#
# Why: several chats work at the same time, each in its own worktree. Two checks at once overload
# the computer, tests fail only for being slow, and each chat repeats them. And publishing used to
# run everything again on code that had just passed.
#
# The exit code is the check's own. 75 means it never ran, because the turn didn't come.
set -u

say() { printf 'run-check: %s\n' "$*" >&2; }

if [ $# -eq 0 ]; then say 'say which command to run'; exit 64; fi

# A check that calls another one already has the turn: waiting for itself would never end.
if [ -n "${RUN_CHECK_INSIDE:-}" ]; then exec "$@"; fi
export RUN_CHECK_INSIDE=1

# In git's own folder, which all the worktrees share and no commit includes.
if ! shared=$(git rev-parse --git-common-dir 2>/dev/null) || ! shared=$(cd "$shared" && pwd) ||
  ! mkdir -p "$shared/run-check/passed" 2>/dev/null; then
  say 'no git folder to write to: running without a turn'
  exec "$@"
fi
state="$shared/run-check"
root=$(git rev-parse --show-toplevel)
branch=$(git branch --show-current)
ignore="$root/.claude/check-ignore"

# What identifies the code: every file git would commit, as it is now on disk (also the ones not
# added yet), except those in .claude/check-ignore. Fails when that can't be known for sure.
fingerprint() (
  # Files that git was told not to look at could change without being seen here.
  git -C "$root" ls-files -v | grep -q '^[a-zS]' && exit 1
  # Of a repository inside this one git only keeps the commit, not what was changed in it.
  git -C "$root" ls-files -s | grep -q '^160000' && exit 1
  index=$(mktemp) || exit 1
  trap 'rm -f "$index" "$index.lock"' EXIT
  # With its date (-p): git needs it to notice a change made in the same second as the last commit.
  cp -p "$(git rev-parse --git-path index)" "$index" 2>/dev/null || rm -f "$index"
  export GIT_INDEX_FILE="$index"
  git -C "$root" add -A 2>/dev/null || exit 1
  if [ -f "$ignore" ]; then
    while IFS= read -r path || [ -n "$path" ]; do
      case "$path" in '' | '#'*) continue ;; esac
      git -C "$root" rm -r -f -q --cached --ignore-unmatch -- ":(top,glob)$path" || exit 1
    done <"$ignore"
  fi
  tree=$(git -C "$root" write-tree) || exit 1
  printf '%s\n' "$tree" "$(git rev-parse --show-prefix)" "$@" | git hash-object --stdin
)

# Only for half a day: what isn't in the code (the database, the installed tools) also changes.
already_passed() {
  [ -n "$code" ] && [ "${FRESH:-}" != 1 ] || return 1
  [ -n "$(find "$state/passed/$code" -mmin -720 2>/dev/null)" ] || return 1
  say "this same code already passed ($(cat "$state/passed/$code")): not run again"
}

# 0: it's ours. 1: somebody else has it. Anything else: this computer has no way to take turns.
# The system lets go of the turn by itself when this program ends, however it ends.
take_turn() {
  if command -v flock >/dev/null 2>&1; then
    flock -n 9
  else
    perl -MFcntl=:flock -e 'open(my $f, ">>&=", 9) or exit 2; exit(flock($f, LOCK_EX | LOCK_NB) ? 0 : 1)' 2>/dev/null
  fi
}

code=$(fingerprint "$@") || code=
already_passed && exit 0

exec 9>>"$state/turn"
waited=0
limit=${RUN_CHECK_WAIT:-1200}
while :; do
  take_turn
  case $? in
    0) break ;;
    1) ;;
    *) say 'no flock or perl here: running without a turn'; break ;;
  esac
  if [ "$waited" -ge "$limit" ]; then
    say "NOT RUN: the turn didn't come in ${limit}s. It has it: $(cat "$state/holder" 2>/dev/null)"
    exit 75
  fi
  if [ $((waited % 30)) -eq 0 ]; then
    say "waiting for another chat's check: $(cat "$state/holder" 2>/dev/null) (${waited}s)"
  fi
  sleep 2
  waited=$((waited + 2))
done
printf 'branch %s, since %s, process %s\n' "${branch:-none}" "$(date +%H:%M:%S)" "$$" >"$state/holder"

# While it waited, the files may have changed, or the other chat may have checked this same code.
if [ "$waited" -gt 0 ]; then
  code=$(fingerprint "$@") || code=
  already_passed && exit 0
fi

# Without the turn's file (9), so that a program the check leaves running doesn't keep the turn. In a
# group of its own (set -m), so that stopping this stops everything the check started.
set -m
"$@" </dev/null 9>&- &
child=$!
set +m
trap 'kill -- "-$child" 2>/dev/null; wait "$child" 2>/dev/null; exit 143' TERM INT HUP
wait "$child"
result=$?

if [ "$result" -eq 0 ] && [ -n "$code" ]; then
  # Files changed halfway: nobody knows which version passed.
  if [ "$(fingerprint "$@")" = "$code" ]; then
    printf '%s, branch %s\n' "$(date '+%Y-%m-%d %H:%M')" "${branch:-none}" >"$state/passed/$code"
    find "$state/passed" -type f -mtime +7 -delete 2>/dev/null
  else
    say 'it passed, but files changed meanwhile: the next check will run again'
  fi
fi
exit "$result"
