---
description: Build a normal feature end to end, from a short spec to something the owner can try
---
Talk to me in the owner language and at the owner profile (CLAUDE.md). Write everything in the
repository in English.

This is the path for most features. If the change touches a high-risk area (AGENTS.md), use
`.claude/commands/spec.md` instead. If you find that out halfway, stop, commit what works on
the branch, tell me why in a sentence and continue from there.

## 1. Understand
Read docs/business.md → Product, and don't ask me again what it settles. Then read what this change
needs, not everything: the screens and code it touches, their specs, and
any earlier material of mine that covers it (notes, a previous version). Look for what already
exists before planning something new.

## 2. Decide whether to ask me first
List for yourself what you are assuming: who uses it, which data it works with and where it comes
from, what is kept and for how long, what it replaces, and what belongs only to the example or the
first customer I gave you and what has to work for any. Then **stop before creating anything** if
one of these is true:
- I didn't settle something and guessing wrong is expensive: a good part of the work would be
  redone, or people would get a result they can't easily undo in the app. Look hard at anything
  that writes many records at once (an import, a bulk change, a sync): what happens to the ones
  that already exist, to what doesn't match anything, and to information that would be dropped.
- What I asked contradicts how the app works today or something I said before.
- The screen is a kind the app doesn't have and people don't know from other apps, or it changes
  how they find their way (a board, a calendar, an unusual way of filtering). A standard search
  box, form or table doesn't count.
- It depends on how an external provider behaves and docs/providers/ doesn't say it.

To stop, end your turn with one short message in the owner language: **what I'll build**, **what
it doesn't include**, and one numbered list with the decisions you propose, the most important
first, with its alternative and what each one costs me. Ask only what changes the result. For a
new kind of screen, add a sketch. My answer to that list is all you need: don't ask for a second
approval.

If none is true, don't ask for permission: build it, and tell me the small assumptions at the end.

## 3. Build
1. Create the `build/<short-name>` branch from `main`, or stay on the current one if this
   continues its work. Leave alone uncommitted changes that aren't yours. Turn on the marker:
   `touch .build-active` (while it exists you can't finish with failing tests; remove it before
   stopping to ask me anything).
2. Write `specs/NNN-short-name/spec.md` (next free number), at most about 300 words: first line
   "Status: in progress", then goal, what it does, edge cases, acceptance criteria (AC-01…) and
   what is out of scope. If it writes data, the edge cases include a save that fails halfway, the
   same request twice and two people at the same time. No `tasks.md`; add `decisions.md` only for
   a ruling worth keeping.
3. If it has screens, follow AGENTS.md → Screens. If the project has no `DESIGN.md`, write it now.
4. Build it yourself, without subagents. For each criterion a test can check, write the test
   first and see it fail. While you work, run only the tests of what you touched. If a
   criterion can't be met as written, mark it ⚠️ with the reason; never reword it silently.

## 4. Check
1. Update the documents (Finish, point 1) and commit, so that what is checked is what gets
   published. Then, **at the same time**, run the full check from AGENTS.md → Commands in the
   background and invoke the `refuter` once for the whole feature, with: the feature folder, the
   commit range, that the check is running, and the risks you know of. Don't change any file until
   both have finished.
2. Fix together what either of them found, with a test for each failure, and commit.
3. If the verdict was FIX, or making the check pass changed anything other than tests and documents,
   ALWAYS have the fixes reviewed, at the same time as the check: a new `refuter` with `model: sonnet`, the failures it has to see closed, the commits that fix them and
   nothing else. Leave out `model` when a fix touches a high-risk area or is as big as a feature.
   At most three reviews. If the third still says FIX, find the root cause as in `/debug` and tell
   me what is left.
4. The last commit has to have passed the full check. Run it: if it already did, it says so.

## 5. Finish
1. The documents that describe something you changed, only those, and the feature's line in
   docs/status.md, were updated before the check. Set the spec's first line to "Status: done" and
   write its `Times:` (CLAUDE.md).
2. Remove the marker (`rm -f .build-active`), commit and push the branch. Don't merge:
   that's `/deploy`.
3. Tell me in a few lines: what it does now, what you assumed, anything ⚠️, and **what you can
   try now**: how to open it and the steps to follow, covering every criterion.
