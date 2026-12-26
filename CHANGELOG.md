# Changelog

All notable changes to this skill. Versions follow [SemVer](https://semver.org/); the version in `.claude-plugin/plugin.json` matches the newest entry here.

## [4.14.0] - 2026-12-26
### Added
- `references/lessons.md`: mistakes from a finished team project on shared hosting, each with its cause and the habit that prevents it: releases, shared hosting, published numbers, testing, demos, and working with me and with agents. SKILL.md and the devops, QA/SDET and project-lead roles link to it.
### Changed
- Verify (3.8): a refactor or clean-up is compared with the old code on the same data. Deploy (3.9): the backup covers the running site, not only git, and has been restored once. CI (6.5): a job that fails with no steps never ran, so its annotation comes first.

## [4.13.0] - 2026-12-04
### Added
- `obscura` route (h4ckf0r0day/obscura v0.2.8, Apache-2.0), on request only: a free headless browser, also an MCP server, for fast fetches of public pages, seed data from sites that allow it, and apps that fetch pages. Always with `--obey-robots`; never the stealth build or `--stealth`, `--allow-private-network` or a non-loopback host. Not for UI checks (its own engine, not Chrome) or signed-in sites. setup.md lists the pin, the checksum step, the MCP command and the security-review findings.

## [4.12.1] - 2026-12-04
### Fixed
- `LICENSE` is back to the Apache License 2.0 text. The repository stays Apache-2.0, matching `plugin.json`, `NOTICE`, the README and `vendor/LICENSES.md`, which points to it for the bundled Apache-2.0 skill.

## [4.12.0] - 2026-12-04
### Added
- `references/performance.md`: a 32-item speed checklist so built apps don't feel slow. Tier A applies to every app: skeleton screens, request deduplication, debounced search, pagination, WebP/AVIF and lazy images, Brotli/gzip, browser caching, CDN, timeouts, parallel requests, selected columns, N+1, indexes, pooling, code splitting, late third-party scripts, self-hosted fonts, re-renders, unused dependencies, slow-phone tests and real-user metrics. Tier B items each name the measured need that justifies them: optimistic UI, streamed AI answers, job queues, virtualized lists, SSR/SSG, Redis caching, region placement, OpenTelemetry tracing, load balancing and a CI speed budget. Free defaults throughout.
- The plan (3.6) gets a "Speed" line choosing the Tier B items, verify (3.8) adds a slow-phone pass, and review (6.3) cites checklist items. The frontend, backend, web-perf-a11y and database roles link to it.

## [4.11.3] - 2026-12-03
### Changed
- Context7 leaves the first-run plugin list: its hosted MCP now returns 401 without a sign-in, and both the claude.ai connector and the plugin sign in to it, so Context7 needs a Context7 account either way (G3). Once signed in, the route uses whichever copy is connected; the plugin is added only after a yes. The changed list means first-run setup asks once more.

## [4.11.2] - 2026-12-03
### Fixed
- Setup scripts find the `claude` CLI that the Claude desktop app bundles on Windows when none is on PATH, so plugins install without typing anything.
- Plugins already installed from any marketplace, or synced from claude.ai, are skipped instead of installed twice; marketplaces already added are not added again (re-adding one fails).
- When no `claude` CLI exists, the printed `/plugin` commands now say they go in Claude Code's message box, not a terminal.

## [4.11.1] - 2026-12-03
### Fixed
- `scripts/setup.sh --yes` installed only the first skill and then reported done: `npx` read the rest of the list from the loop's input. Each command now gets empty input. The PowerShell script was not affected. If an earlier run marked setup as done, delete `~/.claude/build-studio/setup.json` and run it again.

## [4.11.0] - 2026-12-03
### Added
- archify (tt-a1i/archify, Apache-2.0 or MIT) as an on-request route for an explorable offline HTML diagram or a README SVG. Not auto-installed: it runs Node and headless Chrome on every use and a background update check; setup.md gives the two variables that turn the check and its in-page notice off. Its default "offer an explainer" mode is switched to on-demand, and it never edits CLAUDE.md.
### Changed
- 3.3 and the architecture template: the ASCII or Mermaid diagram stays in ARCHITECTURE.md; an HTML or SVG render may sit beside it, never instead of it.

## [4.10.0] - 2026-12-03
### Added
- Context7 (claude-plugins-official, MIT upstream) in the first-run plugin list and as the route for current library docs (rules 1.6, 4.4). Queries name the library and a generic question only, never code, keys or project names. The skill gap check now counts a hosted MCP listed in setup.md as pinned by its marketplace commit.
- 3.8: when all tasks pass, the built-in /simplify runs once on the branch diff, then one whole-branch /code-review at medium (high when a task is HIGH risk). Never ultra (billed), max only on request, never `--fix`: findings are triaged first. 6.3 names it as the whole-branch pass.
- vibe-wise (Anthropic plugin directory, MIT) as an on-request route for a learning mode; not auto-installed because its session hook needs Python 3.
### Rejected
- superpowers as an install (its session hook overrides this skill's routing; its content is already paraphrased here), gstack (unpinned clone, writes hooks into global settings, downloads a browser, pays other model APIs), the code-simplifier and code-review plugins (duplicates; reviewers pinned to other models).

## [4.9.0] - 2026-12-03
### Added
- **First run** (SKILL.md, after the owner profile): `references/setup.md` lists every skill and plugin the routes use, pinned to a full commit, with license and any paid key. On first use it is shown once; one yes installs it all for Claude Code and Codex through `scripts/setup.sh` / `setup.ps1` (`npx skills@1.10.0 add <repo>@<sha>`, telemetry off; plugins through `claude plugin`, or the `/plugin` commands to type). The answer is saved in `~/.claude/build-studio/setup.json` and asked again only when the list changes. Paid, hook-registering, unlicensed or private routes are listed under "Never installed automatically".
- **Weekly update check**: `.github/workflows/update-check.yml` runs `scripts/check-updates.sh`, which compares each pin and bundled guide with upstream, refreshes only the files already bundled, runs the install scan on what changed and opens a pull request with compare links. Nothing merges automatically.
- **Four project files before code** (3.0, 3.2-3.4): PLAYBOOK.md, PRD.md, ARCHITECTURE.md (new `templates/architecture.md`) and ESSENTIALS.md (new `templates/essentials.md`, an outline under 40 lines that every prompt and build agent reads). Before G2 a fresh Opus agent critiques the plan: what is wrong, what breaks, what is overkill, what did we miss; answers that hold update all three files.
- Bundled `claude-automation-recommender` (anthropics/claude-plugins-official, Apache-2.0, unchanged) for choosing a repo's hooks, MCP servers, subagents and plugins, with build-studio's overrides in the vendor index.
- Routes: headroom-ai's `compress()` per project for an app's own LLM token limits (never its proxy or hooks); `deprecation-and-migration` (addyosmani/agent-skills, MIT) for replacing or removing a feature, API or library.
- ai-llm role: a multi-provider gateway (OmniRoute, LiteLLM) only for the app's own calls, bound to 127.0.0.1 with a key, never with a Claude subscription token, never under Claude Code.
- Section 10: a pitfall remembered twice becomes a skill lesson (idea from rebelytics/one-skill-to-rule-them-all, CC BY 4.0).
- Ideas from addyosmani/agent-skills: 6.3 flags an easier bar in builder diffs (skipped tests, removed assertions, new suppressions); reviewers get the diff and the check, not the author's reasoning; the end-of-stage playbook update records uncommitted files, check results and pending gates, and a new session starts from it; tech-lead rule 16 checks for stale docs with git history.
### Changed
- Bundled emil guides refreshed to upstream f2a50de. design-taste-frontend stays frozen at eaf4067: upstream became a script-driven skill.
- Install scan also flags faked billing or client headers.
- Lint: every route must be in setup.md with a full commit pin, every vendor folder listed; the "route installed on this machine" check is now a warning; broken links inside bundled third-party text are warnings.
- PRD template points to the playbook and essentials (the idea brief was merged in 4.4).
### Rejected
- claude-mem (9 hooks logging every tool call, analytics on by default, edits settings), headroom's proxy and hooks (rewrite `ANTHROPIC_BASE_URL`, telemetry on by default), OmniRoute for Claude Code (fakes Claude Code billing headers on subscription tokens, open LAN bind by default), task-observer as an install (loads every session, logs every turn).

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
