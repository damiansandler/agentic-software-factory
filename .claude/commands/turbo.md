---
description: Turn turbo mode on or off, for when there is little time
argument-hint: "[off]"
---
Talk to me in the owner language and at the owner profile (CLAUDE.md). Write everything in the
repository in English.

Turbo builds with the fewest steps that still keep the app working, and leaves the rest for when it
is turned off. Its state is the **Turbo** line in CLAUDE.md, one of three:
- `off`
- `on, unreviewed since <commit>`
- `off, unreviewed since <commit>`

Only I turn it on or off. Never do it, or suggest it, to get past a failing test or a review.

**Never on `main`**, in any of the three moments below: if you are on it, first create a branch with
a free name (`build/turbo`, `build/turbo-2`…) and go on there. Only `/deploy` changes `main`.

## Turn it on (`/turbo`, "turbo mode")
1. If `.build-active` exists, or this branch brings a spec that isn't "Status: done", a feature is
   half built: tell me, and ask whether to finish it first. If I say no, delete the marker (`rm -f
   .build-active`).
2. If there are uncommitted changes, show them to me and ask whether to commit them. Never discard
   them.
3. Change the line to `on, unreviewed since <commit>`. If it already named a commit, keep that one:
   what came after it was never reviewed. If not, it is the current commit or, when step 1 found a
   half-built feature, the point where the branch left `main` (`git merge-base main HEAD`). Commit.
4. Tell me in one or two sentences what is skipped, and that `/turbo off` brings it back.

A project without code or without `/setup` can start here, with `git init` and a first commit if it
has none. Ask only once, in one message with your suggestions, what I haven't said yet: what it is
and who it is for, the main thing a person does in it, and which apps I like. Write it in
docs/business.md → Product and, in a few lines, in `DESIGN.md` (as in `.claude/commands/setup.md` →
How it looks, without the sample screen). Leave the rest of `/setup` for when turbo is off. Choose
the simplest stack that runs with one command and refreshes the screen by itself, say which in one
line, and fill in Stack and Commands in AGENTS.md.

## While it's on
This replaces the paths of CLAUDE.md, for each request:
1. **Don't ask: decide**, and say at the end what you assumed. If the request is big, build first
   the smallest version that can be seen working, and say what is left.
2. Build it with what the project already has, made-up data included.
3. Keep a few quick tests of the main path, start to end, that take seconds (the first request
   writes them; note their command in AGENTS.md → Commands). Run them after each change, and add to
   them only when the main path changes.
4. Look at the changed screen once in the running app. Leave the app running.
5. **Commit each change that works, on its own.** That is the way back: to undo one, `git revert`
   it. If a change fails twice, stop insisting: undo your own edits since the last commit, tell me,
   and propose a simpler way. Changes in those files that aren't yours stay as they are.
6. Start every answer with "Turbo on" in the owner language. Then, in three lines at most: what I
   can try now, and what you assumed. Where the change is, only if I ask.

Skipped until it's turned off: the spec, the other documents, the time estimate and `Times:`, the
full check and the `refuter`.

**Never skipped:** the Hard rules of AGENTS.md. And a change to a high-risk area goes by its normal
path, turbo or not, when it touches real data, real people, real money or a live service; but on the
current branch, not on a new one from `main`, which wouldn't have what was built in turbo. With
made-up data, build it and tell me it is one of the things to review.

## Turn it off (`/turbo off`, "turn turbo off")
1. Change the line to `off, unreviewed since <commit>`, keeping the commit, and commit. From here
   on, new requests take their normal path.
2. Tell me about how long the review takes, and do it now unless I say there's no time. If I do,
   stop here: the line keeps the review pending, and `/turbo off` later does it.
3. Write one short `specs/NNN-name/spec.md` with what was built since that commit: what it does,
   what you assumed, and its criteria. Add the tests its criteria lack, and bring the documents up
   to date. If the project has no Check yet, set it up (AGENTS.md → Commands,
   `.claude/test-command`).
4. Check it as in `.claude/commands/feature.md` → Check, with everything since that commit as the
   range. Tell the `refuter` it was built in turbo, and which high-risk areas it touched.
5. Only when the check passes and the review has no FIX left, change the line to `off`, set the spec
   to "Status: done", commit and push the branch. If something is left, the line stays as it is.
6. Tell me what was found, what was fixed and what I can try.
