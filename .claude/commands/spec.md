---
description: Define a high-risk or complex feature with the owner and write its spec for approval
---
Talk to me in the owner language and at the owner profile (CLAUDE.md).

If the owner language and profile are still "not set" (neither CLAUDE.md nor CLAUDE.local.md
sets them), the project hasn't been set up: tell me in one sentence, follow
`.claude/commands/setup.md` first, then continue here.

Read AGENTS.md, ARCHITECTURE.md, docs/business.md, docs/providers/ and the ADRs in docs/adr/.
If "Stack" in AGENTS.md is still _TODO_ (a new project with no code yet), the stack is one
more decision of this interview: include it in the solution directions, with its trade-offs
in plain words, with the library of components `DESIGN.md` names if there are screens, and write my
choice in the spec's technical notes. The first `/build` writes
it into AGENTS.md.

If I typed this command for something that fits a lighter path (CLAUDE.md → Choosing the path),
tell me so in a sentence and ask which one I prefer before going on.

Create the feature folder `specs/NNN-short-name/`, where NNN is the next number after the
highest one in `specs/` (for example `003-export-to-csv`). Everything for this feature
lives there.

Whichever way you get there, the spec has to settle these five topics:
1. The problem and who it is for (with concrete examples), and what belongs only to the example or
   the first customer at hand and what has to work for any.
2. The flow, step by step.
3. The edge cases (an external service fails or is slow, a request or message arrives
   twice, the user abandons halfway, data changes between two steps).
4. Two or three solution directions with their trade-offs; I choose.
5. How we'll know it works.

**If I already have written material** (a file I name, a document in the project, or a detailed
description in my message), start from a draft instead of an interview:
1. Read it and write `spec.md` with everything it settles. Its first line is "Status: draft".
   Start with "ASSUMED:" every line that the material doesn't say, including the edge cases,
   criteria and limits you added, so nothing invented passes as mine.
2. Ask me only what is missing or contradictory, all together in one short numbered list, most
   important first, each question with the answer you propose. The ASSUMED items that matter most go in it.
   Don't reopen what the material already decides. The limits of the rounds, below, also apply.
3. Always include the edge cases of topic 3 that the material doesn't cover, even if the rest
   is complete: that's where most problems hide.
4. Update the draft with my answers. Ask again only if an answer opens a new doubt.

**If I don't**, don't interview me one question at a time. Send one numbered list with the
decisions that matter most in the five topics, the most important first, each with what you propose,
its alternative and what each one costs me. Topic 4 needs separate directions only when they really differ.

**Rounds of questions: one, or two at most, with five questions or fewer each.** Every question
carries the answer you recommend, worded so that "yes to all" accepts them. Look up yourself what can
be looked up. If an answer to the first would change the whole approach, ask only that in the first
round and the rest in the second. Otherwise a second round is only for a doubt that my answers opened
and that changes what gets built. Everything else, decide it yourself and list it in the spec under
"Decided without asking", so I see it before approving. The same goes for the ASSUMED items that don't
fit in the rounds.

If something depends on how an external provider behaves and it's not in docs/providers/,
tell me instead of assuming it.

If the feature has screens, follow AGENTS.md → Screens, points 1 to 3. Only when point 2 calls for
a throwaway prototype, generate `specs/NNN-short-name/prototype/index.html` before asking for my
approval: a single file, with fake data and no backend, that shows every screen and state and lets
me click between them. Try it yourself first, as point 2 says. Tell me how to open it and adjust it
with my comments until I like it.

Write `specs/NNN-short-name/spec.md`, in English, with: goal, flow, confirmed
screens (if any), business rules, edge cases, acceptance criteria (a numbered list of
verifiable things, written in product language: AC-01, AC-02…), out of scope and technical
notes. Keep it as short as it can be: one line per rule and per criterion, nothing said twice.
The IDs never change once approved; if a criterion is dropped, its ID is retired.

If a product or architecture decision I make here is durable (it will outlive this
feature: who pays, which provider, a limit, a security rule), propose an ADR for
docs/adr/ using docs/adr/template.md and link it from the spec.

If the requirements change after approval, edit the spec, show me what changed and wait for
a new approval.

Before showing me the final spec, check that no "ASSUMED:" is left in it: each one is either
confirmed by me, moved to "Decided without asking" or removed.

Show me the spec and wait for my approval: "approved", or "aprobado" when the owner language
is Spanish. Nothing else counts as approval. Only then add the line "Status: approved" (always
in English) at the top of the spec, replacing "Status: draft" if it's there.

When you ask for my approval, tell me that approving also starts the build, unless I say I only
want it written. Once approved, follow `.claude/commands/build.md`. Never build before that.
