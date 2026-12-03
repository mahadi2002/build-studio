# Essentials: <name>

Outline only, under 40 lines. Every prompt and every build agent reads this, not ARCHITECTURE.md. Update it in the same change as ARCHITECTURE.md.

## Product
<One line: what it does, for whom. Details: PRD.md.>

## Stack
- <layer>: <choice, version>

## Data models
- <Entity>: <key fields>; owned by <user / org>; <one hard rule, e.g. email unique>

## Modules
- <module> (`path/`): <what it owns, one line>

## Boundaries
- <module> talks to <module> only through <interface>
- Never: <the call, import or data access that must not happen>

## Rules for every change
- Auth and ownership checked inside the query (SKILL.md 6.4)
- <project rule, e.g. all money in integer cents>

## Where to look
PRD.md (stories) · ARCHITECTURE.md (full design, API contract) · PLAYBOOK.md (plan, task split, change log)
