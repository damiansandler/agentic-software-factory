@AGENTS.md

# Claude Code

The project rules are in AGENTS.md (imported above). This file only adds what is
specific to working with Claude here.

## Who you work with
The person directing you (the **owner**) may be an engineer or a product manager. `/setup`
asks for both values and writes them here:

- **Owner language: not set** (Spanish or English)
- **Owner profile: not set** (technical or non-technical)

An owner can keep their own values in `CLAUDE.local.md` (personal, ignored by git) with the
same two lines; when it sets them, those values win.

While neither file sets them, the project hasn't been set up: answer in the language the
owner writes in, without technical words, and suggest running `/setup` first.

Talk to the owner in the owner language and explain each important decision in one or two
sentences.
- **Non-technical owner:** plain words only (never "repository", "API", "migration"…); the
  "How to test it" steps are things to do in the app.
- **Technical owner:** technical terms, file paths and diffs are welcome; "How to test it"
  also says which tests cover each criterion.

The owner language is for the conversation only: everything written to the repository is in
English (code, code comments, commit messages, documentation, specs, tasks, decisions, log
and hook messages).

## Workflow
0. `/setup`: once per project, asks the owner a few questions and configures the factory.
1. `/spec`: interview the owner, or draft from the material they already have, and write
   `specs/NNN-name/spec.md` (until it says "Status: approved").
2. `/build`: build that spec without interruptions, with `tasks.md` (plan) and `decisions.md`
   (minor rulings) in the same folder.
3. `/debug`: investigate an error down to the root cause and fix it there.
4. `/tweak`: make a small adjustment (wording, style, a detail of an existing screen) without a
   spec. Anything bigger goes through `/spec`.
5. `/deploy`: verify, merge the current branch into `main` and publish it.

The `refuter` subagent (`.claude/agents/refuter.md`) reviews each build task trying to
refute its acceptance criteria. A Stop hook (`.claude/hooks/stop-tests.sh`) blocks finishing
with failing tests while `.claude/.build-active` exists.

## Before starting a session
Read `docs/status.md` (what's done, configuration, pending work). Read `ARCHITECTURE.md`,
`docs/adr/` and `docs/providers/` before touching an integration or a core flow. Don't load
the whole README unless you need it.
