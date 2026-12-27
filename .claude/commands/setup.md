---
description: Set up the factory in this project (once, right after copying it)
---
Set up the Agentic Software Factory for this project. The owner may not program: ask
ONE question at a time, in the language they write in, and never ask them for something you
can find out yourself by reading the project. Write everything in the repository in English.

If the owner language and profile are already set (in CLAUDE.md → "Who you work with" or in
CLAUDE.local.md), the project is already set up: tell the owner and stop, unless they ask to
change something specific.

If the folder isn't a git repository, tell the owner and offer to start one (`git init`)
before going on: every later command depends on it.

## 1. Files the copy overwrote
Skip this step for a project created with "Use this template".

If the factory was copied into a project that already existed, some of the project's own
files may have been overwritten (typically README.md, .gitignore, CLAUDE.md or AGENTS.md).
Find them with `git status` / `git diff`, or, if the copy was already committed, by comparing
with the commit before the one that added `.claude/commands/`. For each one except README.md
(step 4 handles it), bring the project's version back and merge in what the factory's version
adds. Tell the owner, in one sentence, which files you merged.

## 2. How to talk to the owner
Ask, in this order:
1. Which language they want to work in (Spanish or English).
2. Whether they program (technical) or not (non-technical).

Write both answers in CLAUDE.md → "Who you work with", replacing "not set". From here on,
talk to them in that language and at that level.

## 3. The project
1. Ask what the product is, who it is for and what problem it solves, in a few sentences.
   Fill in "Project in one paragraph" in AGENTS.md and "Product" in docs/business.md. From the
   answer, add this product's own lines to "High-risk areas" in AGENTS.md and tell the owner
   which ones they are. Then ask which apps its users already know, or the owner wants it to work
   like, and write them in AGENTS.md → Screens → Reference apps ("none" if there is none).
2. If the project already has source code (not only docs or configuration), find out
   yourself the stack, how to start it, and the test, lint and build commands. Fill in
   "Stack" and "Commands" in AGENTS.md (the check, through `.claude/scripts/run-check.sh`), put
   that check in `.claude/test-command`, and add the stack's usual ignores to `.gitignore`. Look at
   `.claude/check-ignore`: take out what a test, a linter or the build of this project does read.
   Tell the owner what you found in one or two sentences, and ask whether those commands may run
   without asking for permission each time.
   If they agree, add them to `.claude/settings.json` following the permissions rule in
   `.claude/commands/build.md` → "Before starting". If they don't, write "Permissions: always
   ask before running these commands" under "Commands" in AGENTS.md, so `/build` respects it.
   If there's no source code yet, leave those sections as _TODO_: the first `/spec` proposes
   a stack and the first `/build` fills them in.

## 4. The README
If README.md still describes the factory (its title is "Agentic Software Factory"), replace
it with the project's own README, following this shape:

```markdown
# <Project name>

<One or two sentences: what it is and who it's for.>

## Run it locally
<The commands to install, configure (see `.env.example`) and start it. Kept up to date by
`/build`. Until there is code: "Nothing to run yet.">

## Where to read more
- How it works: [ARCHITECTURE.md](ARCHITECTURE.md)
- What's done and what's pending: [docs/status.md](docs/status.md)
- Product and business rules: [docs/business.md](docs/business.md)
- Rules for coding agents: [AGENTS.md](AGENTS.md)

Built with [Agentic Software Factory](https://github.com/damiansandler/agentic-software-factory),
an Agentic Development Lifecycle for Claude Code.
```

If the copy overwrote the project's own README (step 1), bring that one back instead and add
only the "Where to read more" section to it.

## 5. The license
LICENSE is the factory's MIT license, in the factory author's name. Ask the owner whether to
keep MIT with their own name, use another license, or remove it (for a private project).
Apply the answer.

## 6. Finish
Commit the setup on the current branch (`chore: set up the Agentic Software Factory`); it is
configuration, not a feature, so it needs no `build/` branch. Don't push. Then tell the owner,
in two or three sentences, what you configured and that from now on they can ask for what they
want in their own words, without commands. Mention that where to publish is decided the first
time they ask to publish.
