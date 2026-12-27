#!/usr/bin/env bash
# Tests of run-check.sh, in throwaway repositories: bash .claude/scripts/run-check.test.sh
set -u
script=$(cd "$(dirname "$0")" && pwd)/run-check.sh
unset RUN_CHECK_INSIDE FRESH RUN_CHECK_WAIT
base=$(mktemp -d)
trap 'rm -r -f "$base"' EXIT
failed=0

ok() { if [ "$2" = "$3" ]; then echo "ok    $1"; else echo "FAIL  $1: expected '$3', got '$2'"; failed=1; fi; }
runs() { wc -l <"$log" 2>/dev/null | tr -d ' ' | sed 's/^$/0/'; }
check() { bash "$script" "$@" 2>>"$base/err"; }
until_true() { for _ in $(seq 100); do if eval "$1"; then return 0; fi; sleep 0.1; done; echo "FAIL  never happened: $1"; failed=1; return 1; }

# A repository with one commit and a second worktree. The check writes a line in $log each time it runs.
fresh() {
  dir="$base/$1"; log="$base/$1.log"; : >"$log"; mkdir "$dir"; cd "$dir" || exit 1
  git init -q -b main .; git config user.email t@example.com; git config user.name t
  mkdir -p .claude specs/001-a; echo 'specs/**/*.md' >.claude/check-ignore; echo 'ignored.txt' >.gitignore
  echo one >code.txt; echo spec >specs/001-a/spec.md; echo data >specs/001-a/data.json
  git add -A; git commit -q -m first; git worktree add -q -b other "$dir-other"
}
run="echo ran >>\$LOG"
export LOG

fresh skip; LOG=$log
check sh -c "$run"; check sh -c "$run"; ok 'the same code is checked once' "$(runs)" 1
(cd "$dir-other" && check sh -c "$run"); ok 'also from another worktree with the same code' "$(runs)" 1
FRESH=1 check sh -c "$run"; ok 'FRESH=1 runs it anyway' "$(runs)" 2
check sh -c "$run; true"; ok 'another command is another check' "$(runs)" 3
echo two >code.txt; check sh -c "$run"; ok 'a changed file runs it again' "$(runs)" 4
git commit -q -am second; check sh -c "$run"; ok 'committing what was checked does not' "$(runs)" 4
echo new >new.txt; check sh -c "$run"; ok 'a file not added to git yet runs it again' "$(runs)" 5
ok 'and it stays out of the commit' "$(git status --porcelain)" '?? new.txt'
echo changed >specs/001-a/spec.md; check sh -c "$run"; ok 'a file of check-ignore does not' "$(runs)" 5
echo changed >specs/001-a/data.json; check sh -c "$run"; ok 'one beside it does' "$(runs)" 6
touch -t 202001010000 .git/run-check/passed/*; check sh -c "$run"; ok 'an old pass no longer counts' "$(runs)" 7
git update-index --assume-unchanged code.txt; check sh -c "$run"; check sh -c "$run"; ok 'with files hidden from git it always runs' "$(runs)" 9

fresh second; LOG=$log
now=$(date +%s); while [ "$(date +%s)" = "$now" ]; do :; done
echo bbb >code.txt; git commit -qam b; echo ccc >code.txt
sleep 1.1; git -C "$dir-other" merge -q --ff-only main; (cd "$dir-other" && check grep -q bbb code.txt)
check grep -q bbb code.txt; ok 'a change of the same size in the same second is seen' "$?" 1

fresh inside; LOG=$log
git init -q sub; (cd sub && git config user.email t@example.com && git config user.name t && echo a >a && git add a && git commit -qm a)
git add sub 2>/dev/null; check sh -c "$run"; check sh -c "$run"; ok 'with a repository inside it always runs' "$(runs)" 2

fresh unadded; LOG=$log
git init -q sub; (cd sub && git config user.email t@example.com && git config user.name t && echo good >a && git add a && git commit -qm a)
check grep -q good sub/a; echo bad >sub/a; check grep -q good sub/a; ok 'also when that repository was never added' "$?" 1

fresh fail; LOG=$log
check sh -c "$run; exit 3"; ok 'the exit code is the one of the check' "$?" 3
check sh -c "$run; exit 3"; ok 'what failed runs again' "$(runs)" 2
check sh -c "$run; echo x >>code.txt"; check sh -c "$run; echo x >>code.txt"; ok 'files changed halfway are not a pass' "$(runs)" 4

fresh turn; LOG=$log; echo b >"$dir-other/code.txt"
slow='echo start >>$LOG; sleep 1.5; echo end >>$LOG'
check sh -c "$slow" & until_true '[ -s "$log" ]'; (cd "$dir-other" && check sh -c "$slow"); wait
ok 'two at once go one after the other' "$(tr '\n' ' ' <"$log")" 'start end start end '

fresh same; LOG=$log
check sh -c "$slow" & until_true '[ -s "$log" ]'; (cd "$dir-other" && check sh -c "$slow"); wait
ok 'who waited for the same code does not repeat it' "$(runs)" 2

fresh busy; LOG=$log; echo b >"$dir-other/code.txt"
bash "$script" sh -c 'echo $$ >>$LOG; exec sleep 30' 2>>"$base/err" & holder=$!; until_true '[ -s "$log" ]'
(cd "$dir-other" && RUN_CHECK_WAIT=2 check sh -c "$run"); ok 'when the turn does not come it says so' "$?" 75
ok 'without having run' "$(runs)" 1
kill -9 "$holder"; { wait "$holder"; } 2>/dev/null
(cd "$dir-other" && RUN_CHECK_WAIT=4 check sh -c "$run"); ok 'a chat that was cut off lets go of the turn' "$?" 0
kill "$(head -1 "$log")" 2>/dev/null

fresh stop; LOG=$log
bash "$script" sh -c 'echo $$ >>$LOG; exec sleep 30' 2>>"$base/err" & holder=$!; until_true '[ -s "$log" ]'
kill "$holder"; { wait "$holder"; } 2>/dev/null; ok 'stopped: it is not a pass' "$?" 143
ok 'and the check stops with it' "$(kill -0 "$(head -1 "$log")" 2>/dev/null && echo alive || echo gone)" gone

fresh chain; LOG=$log
bash "$script" sh -c 'sh -c "echo \$\$ >>\$LOG; sleep 30; true" && true' 2>>"$base/err" & holder=$!; until_true '[ -s "$log" ]'
kill "$holder"; { wait "$holder"; } 2>/dev/null; sleep 0.3
ok 'also what the check had started' "$(kill -0 "$(head -1 "$log")" 2>/dev/null && echo alive || echo gone)" gone

fresh left; LOG=$log
check sh -c 'sleep 20 >/dev/null 2>&1 & echo $! >>$LOG'; echo c >code.txt
RUN_CHECK_WAIT=2 check sh -c "$run"; ok 'a program left running does not keep the turn' "$?" 0
kill "$(head -1 "$log")" 2>/dev/null

fresh nested; LOG=$log
RUN_CHECK_WAIT=2 check bash "$script" sh -c "$run"; ok 'a check inside another does not wait for itself' "$?" 0

mkdir "$base/plain"; cd "$base/plain" || exit 1; log="$base/plain.log"; LOG=$log
GIT_CEILING_DIRECTORIES="$base" check sh -c "$run"; ok 'without git it just runs' "$(runs)" 1

[ "$failed" -eq 0 ] && echo 'All passed.'
exit "$failed"
