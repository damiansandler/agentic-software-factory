---
description: Build an approved spec end to end, without pauses (high-risk or complex features)
---
Talk to me in the owner language and at the owner profile (CLAUDE.md). Write everything in the repository in English.

## Before starting
- The feature is the folder I name, or else the highest-numbered folder in `specs/`.
  If its `spec.md` doesn't exist or doesn't say "Status: approved", stop and tell me.
- Read the spec, ARCHITECTURE.md and whatever you need from docs/.
- If "Stack" or "Commands" in AGENTS.md are still _TODO_ (the first build of a new project),
  fill them in from the stack the spec chose, and add the stack's usual ignores to
  `.gitignore`. If it has screens, the first task that needs them sets up the library of components
  with the colors and type of `DESIGN.md`, and writes there which one it is if the spec changed it.
- Make sure `.claude/test-command` holds the project's check (see AGENTS.md → Commands). If it's
  missing, create it.
- Create the `build/<short-name>` branch from main.
- Make sure `.claude/settings.json` → `permissions.allow` has the test, lint, build and local
  start commands from AGENTS.md → Commands, so they don't stop the build with a permission
  prompt. One entry per command (for example `Bash(npm test:*)`, `Bash(npm run lint:*)`).
  Never allow a whole tool that can run anything (`npx:*`, `npm:*`, `npm run:*`, `node:*`,
  `python:*`…), nor commands that install, publish, deploy or change data. Never touch the
  `deny` list. The check is allowed only with its whole command after `run-check.sh`, never
  `run-check.sh:*`, which can run anything. Skip this if AGENTS.md → Commands says to always ask;
  if I refuse the change, go on without it.
- Turn on the build marker: `touch .build-active`. While it exists, you
  can't finish with failing tests.

## 1. Plan
Write `tasks.md` in the feature folder: small tasks, in dependency order (contracts and
data first, then what uses them, then the screens). For each task, a micro-plan written
for someone without context: ordered steps, exact file paths, which spec criterion each
step covers (by its AC ID) and where its test lives. Continue without waiting for my ok.

## 2. For each task
1. First write the test for each testable criterion, with its AC ID in the test name. Run it
   and confirm it fails for the right reason.
2. Implement the minimum to make it pass. Never weaken, skip or delete a test
   to make it pass. If you add new logic and the number of tests didn't grow,
   that logic isn't covered: mark it ⚠️, not ✅.
3. Run the tests and lint for what you touched.
4. If it has screens, follow AGENTS.md → Screens.
5. One commit per task (Conventional Commits), with the test and its code together.
6. If the task touches a high-risk area (AGENTS.md), invoke the `refuter` subagent with this task
   (never several in one review), the feature folder, the commit range and the test results, and
   wait for its verdict without changing any file. While it is FIX, fix it, commit and ALWAYS
   invoke it again, to review the fix, up to three reviews per task in total, all with the same
   model: here the risk is what counts. The other tasks
   are covered by the review of the whole feature at the end.
7. If the third review still says FIX, apply the /debug protocol (root cause
   before moving on; its regression test is what proves the fix, since there is no fourth
   review) and record the finding in `decisions.md`. If that doesn't
   get it moving either, leave the task marked ⚠️ with a report of where you
   got stuck and move on to the next task that doesn't depend on it.

## 3. Rules during the build
Don't ask me anything. For minor doubts, decide and write one line in the
feature's `decisions.md`: "Ruling: what — why — cost if wrong". If a decision is
durable beyond this feature, also write an ADR in docs/adr/.
If a criterion can't be met as written, mark it ⚠️ with the reason. Never
reinterpret or rewrite it silently: changing a criterion goes back to the owner.
Stop and ask me ONLY if:
1. the operation is irreversible or destructive,
2. it touches secrets, auth, permissions or money beyond what the spec asks for,
3. it would have an effect outside the branch (merge, push to main, the state
   of an environment),
4. the spec is so inconsistent that any path would be a guess.
Before stopping to ask me, remove the marker: `rm -f .build-active`.

## 4. When finished
1. Update the documents (point 3) and commit, so that what is checked is what gets published. Run
   the full check from AGENTS.md (tests, lint, build) in the background and, at the same time,
   unless every task was already reviewed on its own, the `refuter` once for the whole feature. Don't change any file until both have finished.
2. Fix together what either of them found and have the fixes reviewed as in
   `.claude/commands/feature.md` → Check, points 2 and 3, with the same limit of three. The last
   commit has to have passed the full check.
3. README.md, ARCHITECTURE.md, docs/status.md, docs/providers/ and docs/runbooks/, if the feature
   changed what they describe, were updated before the check. Write the `Times:` of the spec
   (CLAUDE.md).
4. Remove the marker: `rm -f .build-active`.
5. Commit what is left and push the branch: `git push -u origin <branch>`.
6. Give me a short summary: what was done, what is ⚠️, which commands you added to the
   permissions (if any), and what I can try now:
   how to start the app and, for each AC ID, the steps to verify it.
