# AGENTS.md — <project name>

Instructions for any coding agent working in this repository. Humans: start with
[README.md](README.md).

> **Template.** Sections marked _TODO_ are filled in with the owner: `/setup` does the project
> (and the stack and commands, if there is already code), the first `/spec` chooses the stack
> of a new project and the first `/build` writes it with its commands, and the first `/deploy`
> does Publishing. Domain rules, known pitfalls and known gaps grow as the project does.
> Everything else is the Factory's way of working and applies as is.

## Project in one paragraph
_TODO: what the product is, who it is for, what environment it runs in (sandbox / test data
only, or real). Link ARCHITECTURE.md for how it works and docs/adr/ for why._

## Where things are
| What | Where |
|---|---|
| How the system works (main flows, data, integrations) | `ARCHITECTURE.md` |
| Durable product and architecture decisions | `docs/adr/` |
| Product, actors, business rules, glossary | `docs/business.md` |
| What's done, configuration, pending work | `docs/status.md` |
| Visual design: colors, type, spacing, components, patterns | `DESIGN.md` (written by `/setup`, or with the first feature that has screens) |
| One file per external provider or service | `docs/providers/` |
| What to do when something breaks | `docs/runbooks/` |
| Feature specs, build plans and build decisions | `specs/NNN-name/` (`spec.md`; `tasks.md` and `decisions.md` when needed) |

## Stack
_TODO: languages, frameworks, database, test runner, and where code lives._

## Commands
_TODO: fill in the real commands._
- Start locally: `…`
- Tests: `…` · Lint: `…` · Build: `…`
- **Check** (everything that must pass before calling something done):
  `bash .claude/scripts/run-check.sh …`
- The Stop hook runs that same check: it goes, alone, in `.claude/test-command`.

## Publishing
_TODO: used by `/deploy`._
- **Where and how:** host, and what triggers a publish (for example, every push to `main`).
- **Online check:** the URLs (and expected status codes) that prove the new version is up,
  and how long a publish usually takes.
- **Secret variables:** the names of the environment variables whose values must never
  appear in a commit (the values live only in the local env file and in the host).
- **Where to look when it fails:** the host's logs screen.

## Hard rules
- **Test environments only** until the owner says otherwise. Never use real credentials or
  real personal data. Never read the env files that hold values (`.env`, `.env.local`…; the
  permission settings block them). Document every variable, without values, in `.env.example`.
- **Secrets** only through environment variables. Never in code, tests, logs or commits.
- **Contracts first:** if the project has an API or data contract, update it before
  implementing against it.
- **External services** are called through a single wrapper per provider with timeout,
  retries and logging (without secrets or personal data).
- **States:** every multi-step operation has an explicit state and valid transitions; a
  failed step can be retried without repeating the previous ones.
- **Other programs on this computer:** run the app on a free port and stop only the processes you
  started, by their id; other copies or projects may be running. Never stop them by name.
- **Never hide a failure:** no empty try/catch, no raised timeouts or retries to make an
  error go away. Find the cause (`/debug`).

## High-risk areas
A change is high-risk when it changes how one of these works, not when it merely uses it.
Adding a column, an endpoint or a business rule isn't high-risk by itself.
- Login, permissions, and what keeps one customer's data apart from another's.
- Money: payments, charges, or a new way of spending it.
- Personal data and secrets.
- Deleting, migrating or rewriting data that already exists.
- Actions outside the product that can't be undone (sending emails, calling a live service).

_TODO: add the ones of this product, one line each._

## Screens
**Reference apps:** _TODO: the apps its users already know, from `/setup`._

For any change a person can see:
1. **Before:** say in one line what the person comes to do and which action is the main one. Look
   at the neighbouring screens and `DESIGN.md`, and reuse their components and patterns. **Before
   making a component**, look for it in the project and then in the library `DESIGN.md` names. Only
   if it is in neither, make it, and add it to `DESIGN.md` so the next screen finds it. If
   `DESIGN.md` names a sample screen, start from it: the change that builds that screen for real
   deletes the file and its mention. If
   `DESIGN.md` doesn't exist, write one page from what the app already uses (in a new project, as
   in `.claude/commands/setup.md` → How it looks) and improve it as features need it.
2. **A kind of screen or interaction the app doesn't have and people don't know from other apps:**
   show it to the owner before building all of it, first as a sketch. Build it with the project's
   real components and sample data, then connect it; don't make a throwaway page. If there is no
   app to build it in yet, or there are alternatives to compare, a throwaway HTML prototype is
   fine. **Before showing a prototype, try it yourself** as an impatient person who isn't technical
   and sees it for the first time: go through the main task to its end, with one row and with many,
   and look for what the reference apps have and this lacks (choosing several, filters that say what
   they hold, states with a clear name, a way back, undo). Fix what stops that person, once, and tell
   the owner in one line what you fixed.
3. **Every state:** empty, loading, error, success and a lot of data. Anything that takes more
   than a second shows that it's working, and how far along it is when that can be known.
4. **Before calling it done:** open the real app in a browser and go through the main action to
   its end, with realistic data, as someone who has never seen it: is it clear what to do, what
   just happened and what comes next? Look at screenshots of the states you changed, wide and
   narrow. Fix what fails and look again, once or twice, not endlessly. If you couldn't open it,
   say so; never claim it was checked.

If the Impeccable skill is installed, use it for the design work: `document` to write
`DESIGN.md`, `shape` for point 2, `polish` before finishing a new or reworked screen. Leave
`critique` and `audit` for when the owner asks for a design review.

## The owner's rules
Corrections the owner made once and that apply everywhere. Read them before building.

_None yet. One line each, as they appear._

## Tests
- Test first: every testable acceptance criterion has a test that fails before the code exists.
- Tests don't depend on external services: they are simulated with fixtures. Live checks
  against a real sandbox are kept apart and run only on demand.
- Async tests poll until the condition holds; never a single read or a fixed wait.
- Tests never touch the development data.
- The whole suite runs only through the Check (Commands): it waits for its turn if another chat is
  running it, and says so when this same code already passed, which counts as passing. While
  building, run only the test files of what you touched. If it exits with 75 it didn't run: run it
  again, never call it passed. A test that fails only when the computer is busy is still a failure
  to explain, not to ignore.
- Never weaken, skip or delete a test to make it pass.

## Domain rules
_TODO: add the rules of this product as they appear (limits, permissions, invariants).
One short paragraph per area._

## Known pitfalls
_TODO: add each surprise that cost time (a library quirk, a provider behaviour), with the fix._

## Known gaps with these rules
_TODO: rules not met yet, so they aren't flagged as new failures. Remove each one when it's fixed._

## Conventions
- Everything in the repository is in English: code, code comments (explaining the why, not
  the what), commit messages, documentation and specs. Only the conversation with the owner
  uses the owner language (see CLAUDE.md).
- If a document that describes the system disagrees with the code, the code wins: fix the
  document. If the code disagrees with an approved spec, that's a bug or a change of
  requirements: investigate, then fix the code or update the spec with the owner's approval.
- **A step that only reads never waits for the owner.** Keep it in a command of its own, apart from
  anything that may ask for permission, and without naming any env file in it (`.env.example` is
  opened with the Read tool). One command that mixes both stops the whole chat until the owner sees it.
- Git: work on a `build/<name>` branch; don't merge into `main` unless asked (`/deploy` does
  it). Conventional Commits (`feat:`, `fix:`, `docs:`…), one per logical step, with the test
  and its code together. Never force push.
