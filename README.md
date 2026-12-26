# Agentic Software Factory

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Built for Claude Code](https://img.shields.io/badge/built%20for-Claude%20Code-d97757.svg)](https://docs.claude.com/en/docs/claude-code/overview)
[![GitHub template](https://img.shields.io/badge/GitHub-template-2ea44f.svg)](https://github.com/damiansandler/agentic-software-factory/generate)

Take software from idea to production with AI agents doing the work and you making the
decisions. A ready-to-use **Agentic Development Lifecycle (ADLC)** for Claude Code.

You ask for what you want in your own words. The agent chooses how much process it needs, builds
it with tests, has another agent try to break it, looks at the result on screen and tells you
what you can try. You decide what matters: anything high-risk, real product doubts and when to
publish. It works whether you program or not: the agents talk to you in your language and at your
level. Any product, any stack, any host.

## How it works
You don't have to know any command. Ask in your own words; the agent picks one of four paths,
says in one line which one and why, and starts:

| You ask for | Path | What happens |
|---|---|---|
| A text, a style, a detail of something that exists | **Small** (`/tweak`) | It changes it, runs all the checks and tells you what to look at. |
| A filter, a form, a screen, a rule | **Normal** (`/feature`), the default | It writes a short spec, builds it with tests, and one independent review covers the whole feature. It asks you first only when a wrong guess would be expensive. |
| Login, permissions, money, personal data, deleting or rewriting data | **High-risk** (`/spec`, then `/build`) | It proposes everything in one list and writes a spec. Nothing is built until you approve it. Each high-risk task gets its own review. |
| Something that doesn't work | **Fix** (`/debug`) | It finds the cause, fixes it and adds a test so it doesn't come back. |

The high-risk path is also the one for the first feature of a new project, because you choose
the technology there, and for anything you want to define in detail first.

```mermaid
flowchart LR
    ask{{"You ask in<br/>your own words"}}
    tweak["Small<br/>change + check"]
    feature["Normal<br/>short spec, build,<br/>one review"]
    spec["High-risk<br/>one list of decisions,<br/>then the spec"]
    q{{"You answer<br/>one list"}}
    g1{{"You say<br/>'approved'"}}
    build["build,<br/>review per<br/>risky task"]
    debug["Fix<br/>root cause + test"]
    g2{{"You try it"}}
    deploy["/deploy<br/>check, secret scan,<br/>merge, online check"]
    ask --> tweak --> g2
    ask --> feature --> g2
    ask -.->|"only if a wrong guess<br/>is expensive"| q -.-> feature
    ask --> spec --> g1 --> build --> g2
    ask --> debug --> g2
    g2 -->|"you ask to publish"| deploy

    classDef agent fill:#5ec4a0,stroke:#2f8f6c,color:#0b2a20
    classDef gate fill:#1f2a5c,stroke:#1f2a5c,color:#ffffff
    class tweak,feature,spec,build,debug,deploy agent
    class ask,q,g1,g2 gate
```

Green: agents do the work. Dark blue: you decide. If a change turns out to be riskier than it
looked, the agent moves it to the right path and tells you.

**When it asks before building.** In the normal path the agent stops first only if:
- guessing wrong would mean redoing a good part of the work, or would leave people with a result
  they can't easily undo (an import that overwrites customers, for example);
- what you asked contradicts how the app works today or something you said before;
- the screen is of a kind the app doesn't have and people don't know from other apps;
- it depends on how an external service behaves and nobody has written that down yet.

It sends one message: what it will build, what it leaves out, and a numbered list of decisions
with its proposal and the alternative for each. You answer once and it builds. If none of those
is true, it doesn't ask: it builds and tells you at the end what it assumed.

**Screens.** The agent follows the project's visual guide (`DESIGN.md`, written with the first
feature that has screens). Before saying a screen is done, it opens the real app and goes through
the main action, wide and narrow. If it couldn't open it, it tells you.

What is always yours:

| Decision | What it means |
|---|---|
| Approve the spec of a high-risk change | Say "approved" (or "aprobado"). Workflow rule: agents don't build a high-risk change without it. |
| Answer real product doubts | The agent asks only when the answer changes the result, everything in one list. |
| Correct it | Say it once. If the correction applies to the rest of the app, it becomes a rule of the project and the agent looks for other places that break it. |
| Try the result | Every delivery ends with what you can try now, step by step. Engineers usually review the branch's diff here too. |
| Publish | Ask for it: _"publish it"_. Workflow rule: agents don't merge into `main` or publish on their own. |

## Why use it
- **Faster from idea to production.** Writing the spec, planning, coding, testing, reviewing
  and documenting are all work agents can do today. What they need is an order to do it in
  and checks that make the result trustworthy. That's what this lifecycle gives them.
- **A lifecycle, not a prompt.** Ad hoc prompting can produce code quickly, but it tends to
  leave gaps in the spec, the tests and the record of why. Here every feature gets a spec,
  tests and an independent review.
- **Only the process each change needs.** A label is changed and checked in one go. A payment
  gets a spec you approve and a review for each risky part. You don't choose: the agent does.
- **For engineers and product managers alike.** A product manager can take an idea to a
  tested, published feature without writing code. An engineer gets the spec, the tests and
  the docs that usually get skipped, and spends their time on the decisions and the review
  instead of the typing.

## Get started
**You need:**
- **To start:** [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) and a
  GitHub account.
- **To build and test:** whatever your project runs on (for example Node.js or Python). The
  agent tells you what's missing and can install it for you.
- **To publish online:** an account on a hosting service (for example Vercel, Netlify or
  Render). The agent asks you about it the first time you run `/deploy`.

**Four steps:**
1. Click **Use this template → Create a new repository** at the top of this page. This makes
   your own copy on GitHub.
2. Open your new repository in Claude Code: on the web at
   [claude.ai/code](https://claude.ai/code) pick it from the list, or on your computer
   download it (`git clone <its address>`) and open that folder in Claude Code.
3. Type `/setup`. It asks you a few questions, one at a time (your language, whether you
   program, what the project is) and configures everything else.
4. Ask for the first thing you want, in your own words. If there is no code yet, the agent
   proposes the technology together with that first feature, and builds when you approve.

**Already have a project?** Open it in Claude Code and ask: _"Copy the files of
https://github.com/damiansandler/agentic-software-factory into this project, except its .git
folder"_. Then type `/setup` (if Claude Code doesn't recognize it yet, reopen the project). It
merges back any file of yours that the copy overwrote.

**Then, every day**, ask in your own words:

| You say | The agent |
|---|---|
| _"This button should say Save"_ | takes the small path |
| _"I want to filter customers by country"_ | takes the normal path |
| _"Only managers can delete customers"_ | takes the high-risk path |
| _"When I edit a customer, the notes disappear"_ | takes the fix path |
| _"Publish it"_ | checks everything, publishes and confirms it's online |

One chat per feature works best: long chats get summarized and lose detail.

If you'd rather choose the path yourself, type the command. The agent follows it, and tells you if
the change turns out to need another path:

```text
/tweak <small adjustment>    → a text, a style or a detail
/feature <what you want>     → short spec, build, one review, ready to try
/spec <feature or problem>   → a detailed spec for you to approve
/build                       → builds the approved spec
/debug <symptom or error>    → root cause, fix, regression test
/deploy                      → check, merge, publish, confirm it's online
```

**Update a project that already uses the factory.** With no work half done, open it in Claude
Code and ask:

```text
Update the factory in this project from https://github.com/damiansandler/agentic-software-factory
(branch main). Work on a new branch and don't touch the product's code.
- Replace .claude/commands/, .claude/agents/refuter.md and .claude/hooks/ with the new ones. If
  one of them has changes made in this project, show me before replacing it.
- In CLAUDE.md, AGENTS.md, .claude/settings.json, .gitignore and specs/README.md, bring in what
  is new and keep everything that is specific to this project.
- Leave my other agents, docs/, specs and .claude/test-command as they are.
Then fill in the high-risk areas of this product and tell me what changed and any conflict.
```

To undo it, don't merge that branch, or revert its merge.

## What you get

### Folder structure

```text
├── README.md                  ← this page (/setup replaces it with your project's own)
├── CLAUDE.md                  ← your language, your level and how the path is chosen
├── AGENTS.md                  ← rules for any agent: hard rules, high-risk areas, your corrections
├── ARCHITECTURE.md            ← how the system works (updated when a feature changes it)
├── DESIGN.md                  ← how it looks (written with the first feature that has screens)
├── LICENSE                    ← MIT (/setup asks which license your project uses)
├── .env.example               ← names of the secret settings, never their values
├── .claude/
│   ├── commands/              ← /setup and the paths: /tweak, /feature, /spec, /build, /debug, /deploy
│   ├── agents/refuter.md      ← the reviewer that tries to break each feature
│   ├── hooks/stop-tests.sh    ← blocks finishing a feature with failing tests
│   ├── test-command           ← the project's test command, used by the hook
│   └── settings.json          ← permissions: what runs without asking, what is blocked
├── docs/
│   ├── status.md              ← what's done and what's pending
│   ├── business.md            ← product, users, business rules, glossary
│   ├── adr/                   ← one file per durable decision, with the why
│   ├── providers/             ← one file per external service
│   └── runbooks/              ← what to do when something breaks
└── specs/
    └── NNN-feature-name/      ← one folder per feature
        ├── spec.md            ← what it does, with numbered criteria (AC-01…)
        ├── prototype/         ← only when there is no app yet, or alternatives to compare
        ├── tasks.md           ← the build plan, for high-risk features
        └── decisions.md       ← small rulings taken during the build, if any
```

Each feature flows one way: `spec.md` → tests and code → review → you try it → publish. If the
requirements change, the spec changes too; an approved one is approved again. Small changes and
fixes don't create a folder.

### Each piece

| Piece | File | What it does |
|---|---|---|
| Rules for the agent | [`CLAUDE.md`](CLAUDE.md), [`AGENTS.md`](AGENTS.md) | How to talk to you, how to choose the path, the hard rules, the high-risk areas, how screens are made and your own corrections. `AGENTS.md` has _TODO_ sections that `/setup` and the first `/spec`, `/build` and `/deploy` fill in with you. |
| `/setup` | [`.claude/commands/setup.md`](.claude/commands/setup.md) | Once per project: asks your language, your level and what the project is, and configures the rest. |
| `/feature` | [`.claude/commands/feature.md`](.claude/commands/feature.md) | The default. Questions only when a wrong guess would be expensive, a short spec, build with tests, a look at the real screen and one independent review of the whole feature (if it finds something, only the fixes are reviewed again, three reviews at most). |
| `/spec` | [`.claude/commands/spec.md`](.claude/commands/spec.md) | For high-risk or complex features, and the first one of a new project. Proposes every decision in one list, with alternatives, or drafts the spec from written material you already have and asks only what's missing. Writes `specs/NNN-name/spec.md` with numbered criteria; once you approve it, the build starts. |
| `/build` | [`.claude/commands/build.md`](.claude/commands/build.md) | Builds an approved spec without pauses: plan in `tasks.md`, test first, one commit per task, a review for each high-risk task and one for the whole feature, at most three rounds each, minor rulings in `decisions.md`. |
| `/debug` | [`.claude/commands/debug.md`](.claude/commands/debug.md) | From a symptom to the root cause, with a regression test. The `refuter` reviews the fix only if it changes how login, permissions, money or the separation between customers work, or modifies stored data. |
| `/tweak` | [`.claude/commands/tweak.md`](.claude/commands/tweak.md) | A small adjustment without a spec: checks that it really is small, changes it, adds a test if the behavior changes, looks at the screen, runs the full check. No `refuter`. |
| `/deploy` | [`.claude/commands/deploy.md`](.claude/commands/deploy.md) | Runs the full check, scans the commits for secrets, merges into `main`, pushes and waits until the new version is online. |
| `refuter` | [`.claude/agents/refuter.md`](.claude/agents/refuter.md) | Sub-agent that tries to prove a finished feature, or a high-risk task, does NOT meet its criteria or breaks a hard rule. Only failures that matter (lost data, security, a criterion that fails in real use, a broken hard rule) send it back; style and wording don't. |
| Tests hook | [`.claude/hooks/stop-tests.sh`](.claude/hooks/stop-tests.sh), `.claude/test-command` | While a feature is being built, Claude Code can't finish with failing tests. |
| Permissions | [`.claude/settings.json`](.claude/settings.json) | Blocks the common ways to read env files with secrets, force push and delete folders recursively. Pattern-based: not every variant. `/setup` or the first `/build` adds your project's own test, lint, build and start commands, so they run without asking. |
| Documentation skeleton | `ARCHITECTURE.md`, `docs/`, `specs/` | Where each kind of knowledge lives: ADRs, providers, runbooks, status, business, specs. |

## Examples

### A normal feature

Most requests need nothing from you until you try the result. An illustrative example:

> **You:** I want to filter customers by country.
>
> **Agent:** Normal path: it's a new filter on a screen that already exists. I'm building it.
>
> _(it writes the short spec, builds with tests, looks at the screen and has it reviewed)_
>
> **Agent:** Done. The customer list has a country filter, and it stays on when you search. I
> assumed that customers without a country appear under "No country". What you can try now:
> 1. Open Customers and pick a country: only those customers stay.
> 2. Search for a name with the filter on.
> 3. Press "Clear" to see everyone again.
>
> **You:** When a filter finds nothing, say so.
>
> **Agent:** Done, and I wrote it down as a rule for every list. The orders list had the same
> problem, so I fixed it too.

When a wrong guess would be expensive, it stops first, once:

> **You:** I want to import customers from a spreadsheet.
>
> **Agent:** I'll build an import with a preview before saving. It won't delete or change
> customers you already have. Tell me the numbers you'd change:
> 1. **Customers that already exist:** I skip them and list them. The alternative is to update
>    them with the file, which can overwrite good data.
> 2. **A company that isn't in the app:** I create it. The alternative is to leave the customer
>    without a company.
> 3. **Rows with errors:** I import the good ones and tell you what's wrong with the rest.
>
> **You:** All good.

### One criterion, from spec to release

The acceptance criteria are numbered (AC-01, AC-02…) and the same list is used at every step:

1. The spec has them in product language. In a high-risk feature you approve them.
2. The build turns each one into a test that fails first, named after its AC ID, then writes
   the code that makes it pass.
3. The `refuter` sub-agent tries to prove each one is NOT met.
4. You try the same list, by AC ID, in "what you can try now".
5. When something breaks later, `/debug` adds a regression test for the reproduced failure.

Agents never reword a criterion on the way. If the requirements change, the spec is updated,
and an approved one is approved again.

An illustrative example of one criterion through the loop:

| Step | AC-01 · The accountant downloads the selected month's orders |
|---|---|
| Spec | A spreadsheet with only the orders of the month you pick. |
| Build | A failing test for the month filter, then the code that makes it pass. |
| Refuter | Tries the first and last day of the month, time zones, and orders from the next month. |
| You | Pick a month, download the file and compare it with the orders you expect. |
| Debug | If a month boundary fails later, reproduce it and add a regression test for that case. |

### Defining a feature with `/spec`

For high-risk or complex features, or, as here, when you want to define something in detail first.
If you already have notes or a document, name it: the agent drafts the spec from it, marks what
it had to assume and asks only what's missing, all together. If you start from an idea, it's a
short conversation: one question if the answer changes everything, then one list with what it
proposes. With someone who doesn't program it never uses a technical word. An illustrative
example:

> **You:** /spec I want customers to be able to download their orders.
>
> **Agent:** Before anything else: who needs the download, and what do they do with it
> afterwards?
>
> **You:** Our accountant. She copies everything into a spreadsheet every month.
>
> **Agent:** Then the goal is to save her that copying. This is what I propose; tell me the
> numbers you'd change:
> 1. **Format:** a spreadsheet file with the month's orders. The alternative is an automatic
>    email on the 1st of every month: less work for her, longer to build.
> 2. **Refunded orders:** they go in the file, marked as refunded.
> 3. **Large months:** up to 5,000 orders; the download may take a few seconds.
>
> **You:** Yes, but leave refunded orders out.

A few minutes later: `specs/004-download-orders/spec.md` with the problem, the flow, the
rules, the edge cases and the numbered acceptance criteria, waiting for "approved". Approving it
also starts the build, unless you say you only want it written.

### Fixing a bug with `/debug`

At any point, describe the symptom (an error, a screenshot, "it does X instead of Y"). You don't
need to type the command.

1. **Reproduce:** make it fail on demand. Not being able to is already a finding.
2. **Isolate:** shrink it to the smallest failing case, ideally a failing test.
3. **Name the cause:** one sentence, with the exact line as evidence, even when the cause is in
   a different part of the system than the symptom.
4. **Fix and guard:** write a test that fails because of the cause, fix the cause, and look for
   the same bug elsewhere. Then you try the fix and, when you're happy, ask for `/deploy`.

It never masks a symptom: no longer timeouts, extra retries or looser checks to make an error
go away. And it doesn't guess: if it can't find the cause, it says what it tried and what
evidence is missing.

## Safety and limits
- **It's a way of working, not a security boundary.** The gates and "never" rules are
  instructions agents follow, and so is the choice of path; the hook and the permissions are the only parts Claude Code
  enforces, and the permissions only catch the command patterns they list. Neither replaces
  access control.
- **For production, add your own guards:** branch protection on `main`, CI that runs the
  tests on every push, and deployment permissions limited to the people who should have them.
- **Tests and review raise confidence; they don't prove correctness.** High-risk changes
  (money, security, personal data) still deserve a human review of the code.

## Design principles
- **Agents propose, you decide.** High-risk specs, real product doubts, accepting the result and
  publishing are always yours. The process isn't your job: the agent chooses it.
- **As much process as the risk deserves.** A label doesn't need a spec; a permission does.
- **You correct something once.** A correction that applies elsewhere becomes a rule of the
  project, in `AGENTS.md` → "The owner's rules".
- **Looks are checked by looking.** A screen isn't done because its tests pass: the agent opens
  the real app and looks at it.
- **Nothing is trusted until it was checked.** In a feature, first the `refuter` tries to break
  it, then you try it. In a small change, the full check and you. In a fix, a test that failed
  before it, the full check and you.
- **A criterion without a test isn't done.** Each one starts as a failing test. If the
  behavior grew and the tests didn't, that's a warning, not a pass.
- **Small doubts don't stop the work.** In a normal feature the agent decides them and tells you
  at the end. In a high-risk one they are logged in `decisions.md`, and once you approve the spec
  the build only stops to ask for irreversible or destructive actions, anything touching
  secrets, auth, permissions or money beyond the spec, effects outside its branch, or a spec
  too inconsistent to follow.
- **Every feature has one home.** One folder per feature (`specs/NNN-name/`) holds the spec,
  the prototype, the plan and the decisions. Decisions that outlive a feature get their own
  file in `docs/adr/`.
- **Your language in the conversation, English in the files.** The agent talks to you in the
  language and at the level `/setup` wrote in `CLAUDE.md` (a teammate can keep their own in
  `CLAUDE.local.md`, which isn't committed). Code, commits, docs and specs are always in
  English.
- **Code says what the system does; the spec says what it should do.** When docs and code
  disagree, the docs are fixed. When code and an approved spec disagree, someone investigates:
  either the code is fixed or the spec is changed with your approval.
- **The way of working improves like code.** A better rule or command is a change to this
  repository, reviewed and versioned like any other.

## Contributing
Issues and pull requests are welcome. A change to a command, a rule or the hook is a change
to the way of working: say in the pull request which problem it solves and how you tried it
on a real project.

## License
[MIT](LICENSE)
