# Agentic Software Factory

[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Built for Claude Code](https://img.shields.io/badge/built%20for-Claude%20Code-d97757.svg)](https://docs.claude.com/en/docs/claude-code/overview)
[![GitHub template](https://img.shields.io/badge/GitHub-template-2ea44f.svg)](https://github.com/damiansandler/agentic-software-factory/generate)

Take software from idea to production with AI agents doing the work and you making the
decisions. A ready-to-use **Agentic Development Lifecycle (ADLC)** for Claude Code.

You ask for what you want in your own words. The agent builds it with tests, has another agent
try to break it and tells you what you can try. It works whether you program or not, in Spanish
or English, with any stack and any host.

## How it works
You don't have to know any command. The agent picks one of four paths, depending on the risk of
the change, and tells you which one:

| You ask, for example | Path | What happens |
|---|---|---|
| _"This button should say Save"_ | **Small** (`/tweak`) | It changes it and runs all the checks. |
| _"I want to filter customers by country"_ | **Normal** (`/feature`), the default | It writes a short spec, builds it with tests, and one independent review covers the whole feature. |
| _"Only managers can delete customers"_ | **High-risk** (`/spec`, then `/build`) | You approve a written spec before anything is built. Each high-risk task gets its own review. |
| _"When I edit a customer, the notes disappear"_ | **Fix** (`/debug`) | It finds the cause, fixes it and adds a test so it doesn't come back. |

High-risk means login, permissions, money, personal data, and deleting or rewriting data. The
first feature of a new project also takes that path, because you choose the technology there.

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

Green: agents do the work. Dark blue: you decide.

**What you decide:**
- **What the product is and how it looks.** Once, at the start: you correct one page and approve one
  sample screen. Every feature starts from them, so you aren't asked again and screens look alike.
- **Doubts that matter.** In the normal path the agent asks before building only when a wrong
  guess would be expensive or hard to undo: one message, with its proposals and the
  alternatives. Small doubts it decides itself and tells you at the end.
- **The spec of a high-risk change.** Nothing is built until you say "approved".
- **Whether the result is right.** Every delivery ends with what you can try now, step by step.
  If you correct something that applies to the whole app, it becomes a rule of the project.
- **How the work improves.** Each feature keeps how long it took and how many rounds it needed. When
  something slowed it, the agent proposes one change to the way of working, and you decide.
- **When to publish.** Say _"publish it"_ (`/deploy`). The agent runs all the checks, looks for
  secrets, merges into `main` and confirms the new version is online.

## Get started
You need [Claude Code](https://docs.claude.com/en/docs/claude-code/overview) and a GitHub account.
The agent tells you what else your project needs, and asks about hosting the first time you publish.

1. Click **Use this template → Create a new repository** at the top of this page.
2. Open your new repository in Claude Code: on the web at [claude.ai/code](https://claude.ai/code),
   or on your computer (`git clone <its address>` and open that folder).
3. Type `/setup`. It asks your language and whether you program, what you want to build and which apps
   you like. Then it writes one page with the product for you to correct, and shows you a sample
   screen before anything is built.
4. Ask for the first thing you want, in your own words.

**Already have a project?** Open it in Claude Code and ask: _"Copy the files of
https://github.com/damiansandler/agentic-software-factory into this project, except its .git
folder"_. Then type `/setup` (if Claude Code doesn't recognize it yet, reopen the project). It
merges back any file of yours that the copy overwrote.

**Two tips:** use one chat per feature, because long chats lose detail. And if you'd rather choose
the path yourself, type its command, for example `/spec I want customers to download their orders`.

## When there is little time
Turbo mode builds with the fewest steps: for a demo, a prototype or a deadline a few hours away.

- **Turn it on:** type `/turbo`, or say _"turbo mode"_. It stays on in that project, also in a new
  chat, and every answer starts by saying so.
- **Turn it off:** type `/turbo off`. The agent then runs all the checks, has everything built in
  turbo reviewed and fixes what comes up. If you can't wait, it stays noted as pending.

| Skipped while it's on | Kept |
|---|---|
| The independent review and the full checks | A few quick tests of the main path |
| The written spec and the documents | A look at each screen that changes |
| Questions: it decides and tells you what it assumed | A saved version of each change, to go back in seconds |

It never skips the hard rules, such as those about secrets. Changes to high-risk areas that touch real
data, people, money or live services still take their normal path.

More mistakes get through in turbo, so turn it off before using the result for real. If you try to
publish without that review, the agent warns you first.

## An example
Most requests need nothing from you until you try the result:

> **You:** I want to filter customers by country.
>
> **Agent:** Normal path: it's a new filter on a screen that already exists. I'm building it.
>
> **Agent:** Done. I assumed that customers without a country appear under "No country". What you
> can try now:
> 1. Open Customers and pick a country: only those customers stay.
> 2. Press "Clear" to see everyone again.

When a wrong guess would be expensive, it asks first, once:

> **You:** I want to import customers from a spreadsheet.
>
> **Agent:** I'll build an import with a preview before saving. Tell me the numbers you'd change:
> 1. **Customers that already exist:** I skip them and list them. The alternative is to update
>    them with the file, which can overwrite good data.
> 2. **Rows with errors:** I import the good ones and tell you what's wrong with the rest.
>
> **You:** All good.

## What's inside

```text
├── CLAUDE.md                  ← your language, your level and how the path is chosen
├── AGENTS.md                  ← the rules: hard rules, high-risk areas, your corrections
├── ARCHITECTURE.md            ← how the system works
├── DESIGN.md                  ← how it looks (written by `/setup` from the apps you like)
├── .env.example               ← names of the secret settings, never their values
├── .claude/                   ← commands, reviewer, tests hook and permissions (see the table)
├── docs/                      ← status, business rules, decisions, providers, runbooks
└── specs/
    └── NNN-feature-name/      ← one folder per feature: spec, and plan and decisions when needed
```

### Each piece

| Piece | File | What it does |
|---|---|---|
| Rules for the agent | [`CLAUDE.md`](CLAUDE.md), [`AGENTS.md`](AGENTS.md) | How to talk to you, how to choose the path, the hard rules, the high-risk areas, how screens are made and your corrections. |
| `/setup` | [`setup.md`](.claude/commands/setup.md) | Once per project: asks your language, your level, what the product is and which apps you like. Leaves one page with the product, the look with a sample screen, and the rest configured. |
| `/tweak` | [`tweak.md`](.claude/commands/tweak.md) | A small adjustment without a spec: checks that it really is small, changes it and runs all the checks. |
| `/feature` | [`feature.md`](.claude/commands/feature.md) | The default: a short spec, build with tests, a look at the real screen and one independent review. |
| `/spec` | [`spec.md`](.claude/commands/spec.md) | For high-risk or complex features: proposes every decision in one list, or starts from notes you already have, and writes a spec for you to approve. |
| `/build` | [`build.md`](.claude/commands/build.md) | Builds the approved spec without pauses: a plan, tests first, a review for each high-risk task and one for the whole feature. |
| `/debug` | [`debug.md`](.claude/commands/debug.md) | From a symptom to the root cause, with a test so it doesn't come back. |
| `/deploy` | [`deploy.md`](.claude/commands/deploy.md) | Runs all the checks, looks for secrets, merges into `main` and waits until the new version is online. |
| `/turbo` | [`turbo.md`](.claude/commands/turbo.md) | For when there is little time: fewer steps while it's on, and everything reviewed when you turn it off. |
| `refuter` | [`refuter.md`](.claude/agents/refuter.md) | The independent reviewer: tries to prove that a feature fails. Only failures that matter send it back, with three reviews at most. |
| Tests hook | [`stop-tests.sh`](.claude/hooks/stop-tests.sh), [`test-command`](.claude/test-command) | While a feature is being built, Claude Code can't finish with failing tests. |
| One check at a time | [`run-check.sh`](.claude/scripts/run-check.sh), [`check-ignore`](.claude/check-ignore) | With several chats open, their full checks take turns, so tests don't fail only for being slow. Code that already passed isn't checked again. |
| Permissions | [`settings.json`](.claude/settings.json) | What runs without asking, and what is blocked: the common ways to read secrets, force push and delete folders. |

The agent talks to you in your language, but code, commits, docs and specs are always in English.

## Safety and limits
- **It's a way of working, not a security boundary.** The rules, the approvals and the choice of
  path are instructions agents follow. Claude Code enforces only the tests hook and the
  permissions, and the permissions only catch the command patterns they list.
- **For production, add your own guards:** branch protection on `main`, CI that runs the tests on
  every push, and deployment permissions limited to the people who should have them.
- **Tests and review raise confidence; they don't prove correctness.** High-risk changes still
  deserve a human review of the code.

## Contributing
Issues and pull requests are welcome. Say which problem your change solves and how you tried it on
a real project.

## License
[MIT](LICENSE)
