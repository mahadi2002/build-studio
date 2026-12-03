# Architecture: <name>

Version: <0.1> · Date: <YYYY-MM-DD> · Gate: G2 pending / approved on <date>
Playbook: PLAYBOOK.md · PRD: PRD.md · Short version: ESSENTIALS.md

## Stack
| Layer | Choice | Why (ADR) | Free-tier limit that matters |
|---|---|---|---|
| Frontend | | | |
| Backend / API | | | |
| Database | | | |
| Hosting | | | |

## Components and data flow
<ASCII or Mermaid diagram: components, who calls whom, where data is stored. A rendered HTML or SVG copy, if any, is linked here and never replaces this block.>

## Data models
### <Entity>
| Field | Type | Rules (required, unique, max) | Owner / who can read |
|---|---|---|---|
| id | | | |
Indexes: <...> · Retention and deletion: <...>

## API contract
| Method | Path | Request | Response | Errors | Auth and role |
|---|---|---|---|---|---|
| | | | | | |

## Modules and boundaries
- <module>: owns <data and files>; talks to <module> only through <interface>.
- Never: <a call or dependency that must not happen, e.g. UI reads the DB directly>.

## Security
Threat model: `threat-model.md` (STRIDE). Auth method, session storage, secrets location, upload rules.

## Cost and scale
- Monthly cost at expected usage: <...>; at 10x: <...>
- Breaks first as usage grows: <...>

## Plan critique (before G2)
| Question | Answer | Applied to |
|---|---|---|
| What is wrong with this plan? | | |
| What breaks? | | |
| What is overkill? | | |
| What did we miss? | | |
Rejected answers and why: <...>
