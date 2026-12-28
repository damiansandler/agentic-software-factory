@AGENTS.md

# Claude Code

The project rules are in AGENTS.md (imported above). This file only adds what is
specific to working with Claude here.

## Who you work with
The person directing you (the **owner**) may be an engineer or a product manager. `/setup`
asks for both values and writes them here:

- **Owner language: not set** (Spanish or English)
- **Owner profile: not set** (technical or non-technical)
- **Setup: not finished** (`/setup` changes it to "done" at its end)

An owner can keep their own values in `CLAUDE.local.md` (personal, ignored by git) with the
same lines; when it sets them, those values win.

While language or profile aren't set, answer in the language the owner writes in, without technical
words. While Setup says "not finished", suggest `/setup` before the first change to the product, once per
chat; in turbo, only when it is turned off.

Talk to the owner in the owner language and explain each important decision in one or two
sentences.
- **Non-technical owner:** plain words only (never "repository", "API", "migration"…); the
  "what you can try now" steps are things to do in the app.
- **Technical owner:** technical terms, file paths and diffs are welcome; "what you can try now"
  also says which tests cover each criterion.

The owner language is for the conversation only: everything written to the repository is in
English (code, code comments, commit messages, documentation, specs, tasks, decisions, log
and hook messages).

## Choosing the path
The owner asks for things in their own words and doesn't have to know any command. For each
request that changes the product, choose the path yourself, say which one and why in one line,
read its file and follow it. Don't ask the owner to type a command or to approve the choice.

| The request | Path |
|---|---|
| Wording, style or a detail of something that exists | `.claude/commands/tweak.md` |
| Something doesn't work as it should | `.claude/commands/debug.md` |
| Anything else: a filter, a form, a screen, a new rule… (**the default**) | `.claude/commands/feature.md` |
| It touches a high-risk area (AGENTS.md → High-risk areas), the owner wants to define it in detail first, or there is no code yet (the stack has to be chosen) | `.claude/commands/spec.md`, and `.claude/commands/build.md` once approved |

- Judge the real risk of the change, not its size or the files it touches.
- If a request mixes several things, use the path of the riskiest one, or split it and say so.
- If it turns out to be riskier than it looked, move to the right path and say so.
- When the owner types a command, that is the path.
- `/deploy` (merge into `main` and publish) runs only when the owner asks for it. `/setup` runs
  once per project.
- A question gets an answer, not a build.

**Turbo: off**

Turbo is for when there is little time. While that line says `on`, every request that changes the
product follows `.claude/commands/turbo.md` instead of the table, and of the estimate and the times
below. Only the owner turns it on (`/turbo`, "turbo mode") or off (`/turbo off`): read that file to do
it. If the line says `unreviewed`, say so when the owner wants to publish or to use the product for real.

Whatever the path:
- **A correction is made once.** When the owner corrects something that would also apply
  elsewhere ("show progress while a file loads"), add it in the same change as a one-line rule to
  AGENTS.md → "The owner's rules", and look for other places that already break it.
- **Say how long it will take** before starting to build, from the `Times:` of similar specs in
  `specs/` (with none, say it's a guess). If it goes over, say so without being asked, with the
  reason and the new estimate. The same when a chat waits: for its turn to run the check, or for a
  permission.
- **End with what the owner can try now**, in concrete steps that work in the app as it is today,
  and with **where the change is**, always the three: saved on GitHub, in the main version, in the
  app the owner opens (and what to do to see it, such as restarting it). Look; don't assume.
- **Close each feature with its times.** Keep one line in its `spec.md`, with the real times (run
  `date`): `Times: asked … · approved … · ready … · published … · rounds: N · slowed by: …`. A
  round is each time the owner asked for changes to something shown. If something slowed it or had
  to be done twice, propose **one** change to the way of working, in a sentence; the owner decides.
  Prefer changing or removing a rule to adding one. If nothing did, say nothing.
- When a feature is finished and the owner starts an unrelated one, suggest a new chat in one line.

The `refuter` subagent (`.claude/agents/refuter.md`) reviews finished features, and each
high-risk task, trying to prove they fail. A Stop hook (`.claude/hooks/stop-tests.sh`) blocks
finishing with failing tests while `.build-active` exists.

## Before starting a session
Read `docs/status.md` (what's done, configuration, pending work). Read `ARCHITECTURE.md`,
`docs/adr/` and `docs/providers/` before touching an integration or a core flow. Don't load
the whole README unless you need it.
