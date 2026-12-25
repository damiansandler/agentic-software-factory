# Specs

One folder per feature: `specs/NNN-short-name/` (three digits, next free number).

| File | Written by | What it holds |
|---|---|---|
| `spec.md` | `/feature`, `/spec` | Goal, what it does, edge cases, numbered acceptance criteria (AC-01, AC-02…), out of scope. The first line is its status. Normal feature: "in progress", then "done". High-risk: "draft", then "approved" once the owner approves it. |
| `prototype/index.html` | `/spec` | Throwaway prototype with fake data, only when there is no app yet to build it in or there are alternatives to compare. |
| `tasks.md` | `/build` | The build plan: small tasks with micro-plans, marked ✅ or ⚠️. |
| `decisions.md` | `/feature`, `/build` | When needed. One line per minor ruling: "Ruling: what — why — cost if wrong". |
