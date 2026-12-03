# Changelog

All notable changes to this skill. Versions follow [SemVer](https://semver.org/); the version in `.claude-plugin/plugin.json` matches the newest entry here.

## [4.8.0] - 2026-12-03
Ideas from affaan-m/ECC (MIT, v2.2.3); the ECC plugin itself is not recommended (its default hooks block first edits, reformat files at stop and log every tool call).
### Added
- Bundled `click-path-audit` (unchanged, MIT): traces each button's handler through shared state to find calls that undo each other. Indexed in the vendor README; the frontend role points to it.
- Rule 1.9: the author never approves its own code; when Opus writes or takes over a task, a fresh Opus agent reviews it.
- Skill gap check: before proposing an install, scan for hidden Unicode, HTML comments and outbound or config-changing commands, list its hooks and what they write outside the project; an unpinned MCP or npx package blocks the install.
- qa-sdet rule 13: two paths of one endpoint (mock vs real, cache vs fresh) return the same fields, tested once.
- frontend rules 15-16: failed requests clear stale data and optimistic updates roll back; `rel="noopener noreferrer"` on new-tab links, server actions validated and auth-checked, no public source maps.
### Changed
- Code review (6.3) correctness check now names silent failures (empty `catch`, `.catch(() => [])`, defaults that hide an error).
- frontend copy rules renumbered 18-20.

## [4.7.0] - 2026-12-03
### Added
- Playwright Test Agents (microsoft/playwright, Apache-2.0) in the qa-sdet role and the routes: set up per project with `npx playwright init-agents --loop=claude`. The planner writes a test plan from the PRD and a seed test, the generator writes the tests, and the healer may fix selectors, waits and test data but never an assertion; a test that fails because the app is wrong is a bug report.
- qa-sdet: Playwright works for any web stack, PHP included; the Playwright MCP or browser pane for checking a UI by hand.

## [4.6.0] - 2026-12-03
### Changed
- Bundled ponytail updated to **Ponytail 5** (v5.3.3, commit ebd8654): scope listed before writing, one small test for non-trivial logic, every code reply ends with what was skipped. `ponytail-review` is now a full ranked review (correct, safe, holds under load, tested, fast, lean) and the long form of 6.3; `ponytail-audit` is a whole-repo quality audit.
- Rule 1.2: shortcuts are marked `shortcut: <limit>, <when to upgrade>` (was `ponytail:`; old markers are still found by ponytail-debt).
- Rule 1.9: agent reports are terse (`path:line` ranges, the check's output, open problems), so the reviewing model's context lasts. Idea from caveman's cavecrew agents.
- Section 9: the finish report leads with what now works, names the stage, numbers my steps, gives time in minutes or hours, caps lists at 5 and ends with one next step. Rules adapted from i-have-adhd (MIT).

## [4.5.0] - 2026-12-03
### Added
- Routes for design work (section 8): `hallmark` for new pages, `unslop` for existing screens and dashboards that look generated, Astryx as a per-project React 19 design system chosen at G2, 21st.dev for component ideas (copied code read in full and license-checked; the MCP needs a key, so G3), and `hairline-create` / `hairline-adopt` for interactive line figures of the product's own object.
- Frontend role: a UI order of choice (the project's own system, then hallmark or unslop, then the bundled guides).
### Notes
- Each new skill's scripts were security-read before install: no telemetry, no eval, no shell injection found. Caveats: Hallmark's image comps send prompts to Together AI and need a paid key; its optional lint hook edits Claude settings, so install it per project if at all; render tools load Puppeteer or Playwright, so run them only in your own projects.

## [4.4.0] - 2026-12-03
### Added
- Step 3.0 **Playbook**: every project starts with `PLAYBOOK.md` (new `templates/playbook.md`), built with the owner through a detailed interview: goal, users, interview record, decisions, scope, plan, task split by agent and model, deploy and rollback, progress and change log. It is approved at G1 and updated, with a dated change-log line, whenever scope, design, stack or plan changes.
### Changed
- Rule 1.9 is now **Models and agents**: plan, interview, research and review on Opus 5.5; research runs in an Opus agent; build tasks run in parallel Haiku 5.5 agents, with HIGH-risk work (auth, payments, uploads, queries built from input) on Sonnet 5.5. Opus reviews every result and sends fixes back, and takes a task over after two failed fixes. One-file fixes skip agents.
- The playbook replaces the idea brief (3.1 output) and PROGRESS.md (section 9, project-lead role).
### Removed
- `templates/idea-brief.md` (merged into the playbook).

## [4.3.0] - 2026-11-27
### Added
- Bundled craft guides in `references/vendor/`: full, unchanged copies of ponytail (all six skills), design-taste-frontend, emil-design-eng, apple-design, animate, review-animations, improve-animations, find-animation-opportunities and animation-vocabulary (18 files, MIT, credited in `references/vendor/LICENSES.md`). An index says when to load each and how they rank against build-studio's own rules.
- Rule 1.2 now carries ponytail's order of preference (not needed → existing code → standard library → native feature → installed dependency → one line → new code) and `ponytail:` shortcut comments.
- Code review (6.3) adds an over-engineering pass and, for UI and motion, the bundled review guides. The frontend and tech-lead roles point to the matching guides.
### Changed
- The lint skips style checks (not link checks) for `references/vendor/`, so the authors' text stays unchanged.

## [4.2.2] - 2026-11-27
### Fixed
- Section 10: the Claude Code update path now releases through the repo (bump the version, push, tag; marketplace installs update themselves) instead of asking for a zip to upload by hand. Uploading a `.skill` stays as the path for uploaded copies only.

## [4.2.1] - 2026-11-27
### Fixed
- README: claude.ai's automatic sync needs the Claude GitHub App to have access to the repository; added how to grant it and how to update by hand.

## [4.2.0] - 2026-11-27
### Added
- The owner profile can come from an installed skill named `build-studio-profile`: a private profile plugin in your own private repo. With claude.ai's automatic marketplace sync it updates claude.ai and Claude Code from one push, so there's no copy to keep in step by hand. It's checked first; the local file and the instructions section still work.

## [4.1.0] - 2026-11-27
### Changed
- License is now **Apache-2.0** (was MIT). See `LICENSE` and `NOTICE`. Copies obtained under 4.0.2 or earlier keep the MIT License.
- The `.skill` package now includes `LICENSE` and `NOTICE`.

## [4.0.2] - 2026-11-26
### Changed
- Owner profile can also come from a "build-studio owner profile" section in the user's instructions or memory, so claude.ai users keep auto-updates (no local file there).
- README: claude.ai install now follows the repo as a marketplace with automatic sync; uploading the `.skill` is the fallback.

## [4.0.1] - 2026-11-26
Lessons from the first real project built with the skill.
### Fixed
- QA/SDET role: Cloudflare Workers and Pages tests use `@cloudflare/vitest-plugin`; the older `@cloudflare/vitest-pool-workers` is deprecated. Added how to apply D1 migrations in tests.
- DevOps role: npm 11+ blocks install scripts by default; approve only the packages the stack needs and review `allowScripts`. Check a CI step's own exit code instead of piping it.

## [4.0.0] - 2026-11-26
First public release.
### Added
- Full lifecycle with four approval gates (G1 PRD, G2 architecture + stack + cost, G3 money, accounts or real data, G4 production).
- Stack selection per project with a comparison table and ADR, and a change-request process for mid-project stack changes.
- 51 role guides in three tiers, with per-stack notes; Tier 3 roles start with a scope check, and low-risk hardware work gets compile-ready code labeled "not tested on hardware".
- Skill gap check: searches for an existing skill only when a step isn't covered; reads candidates as reference; installs only after a yes.
- Owner profile: optional private file for live apps, paid hosting, domain and house stacks.
- Nine templates and a lint script with safety-rule sentinels.
### Changed
- Security rules cite OWASP Top 10:2025; accessibility rules use WCAG 2.2 AA.

## Earlier versions
- 3.x: skill gap check added (private).
- 2.x: rewrite from a single playbook into lifecycle, gates and role files (private).
- 1.x: single playbook with a fixed default stack (private).
