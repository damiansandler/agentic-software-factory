---
description: Make a small adjustment (wording, style, a detail of an existing screen) without a spec
---
Talk to me in the owner language and at the owner profile (CLAUDE.md). Write everything in the
repository in English.

## What counts as a tweak
ALL of these must be true:
- It adjusts something that already exists: wording, style, layout, or a detail such as adding
  a button that triggers something the app already does.
- You can describe the whole result in one or two sentences, with no product decision left open.
- It doesn't add or change a business rule, stored data, an API or data contract, or a call to
  an external service.
- It doesn't touch a high-risk area (AGENTS.md → High-risk areas).
- It doesn't contradict an acceptance criterion in `specs/`. One exception: if I asked for the new
  wording or look myself, that is my decision; update the criterion in the same commit and tell me.

If any is false, tell me which one in a sentence and continue on the path it belongs to
(CLAUDE.md → Choosing the path). If you find out halfway, also tell me what is already changed.

## Steps
1. Read AGENTS.md and only the files the change needs. Search `specs/` for the screen or
   behavior you're about to change, to check the last condition above. If a person can see the
   change, follow AGENTS.md → Screens.
2. Run `git status`. If there are uncommitted changes that aren't yours, leave them alone and
   never include them in your commit. If you're on `main`, create `build/<short-name>` from it.
   If you're on another branch, stay there when the tweak belongs to that work; otherwise
   create the new branch from `main`.
3. If the change alters what the app does, write the test first and see it fail for the right
   reason. Pure wording or style needs no new test. If an existing test checks the exact text
   or look I asked to change, update only that expectation and tell me; never weaken it.
4. Make the smallest change that does it. Don't improve anything else along the way: if you see
   something worth fixing, mention it at the end.
5. Run the full check from AGENTS.md → Commands. If something fails, fix its cause; if it was
   already failing before your change, tell me instead.
6. Review your own diff against the hard rules in AGENTS.md. The `refuter` doesn't run here:
   if you feel the change needs it, it isn't a tweak.
7. If a document describes what you changed, update it.
8. One commit (Conventional Commits), with the test if there is one, and push the branch:
   `git push -u origin <branch>`. Don't merge into `main`: that's `/deploy`.

End with two or three sentences: what changed, what I can try now, and that it gets published
when I ask for it.
