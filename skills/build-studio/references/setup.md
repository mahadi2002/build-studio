# First-run setup

The skills and plugins build-studio routes to (SKILL.md section 8 and the role files), pinned. On first use, show the **Install** tables once and install them after one yes (SKILL.md, First run). A weekly check (`.github/workflows/update-check.yml`) moves the pins in a pull request the owner reviews; never edit a pin by hand to an unread commit.

Commands: `scripts/setup.sh` (bash) or `scripts/setup.ps1` (PowerShell). Without `--yes` they only print what they would run.

## Install

Plain skills, one `npx skills add <repo>@<pin> -s <skills> -g -y` per row, into Claude Code (`~/.claude/skills`) and Codex (`~/.agents/skills`). Telemetry off (`DISABLE_TELEMETRY=1`).

| Skills | Repo | Pin | License | Agents | Notes |
|---|---|---|---|---|---|
| `security-reviewer` | jeffallan/claude-skills | 111c923e6f2dd4ce293265af55662f1c36deb823 | MIT | both | |
| `ship-gate`, `a11y-audit` | alirezarezvani/claude-skills | 40b19f35dbeb989f87fae219f700cbc7af635a61 | MIT | both | |
| `php-best-practices` | asyrafhussin/agent-skills | 55c959869535155ec62ea80f367ce2b54ca1335a | MIT | both | |
| `hallmark` | Nutlope/hallmark | 04977e15f3dfd6ee4b74c887dac3eb52665d6c92 | MIT | both | image comps need a paid Together AI key (G3); skip its lint hook |
| `unslop` | heydamir/unslop | 620163eedb3529d9cd23a3994ed8d287d06f760d | CC-BY-4.0 | both | credit the author if text is reused |
| `hairline-create`, `hairline-adopt` | lucasmarkes/hairline | 034f4bf9902c6adcf3cf39d82f85e6010cb4e094 | MIT | both | |
| `pick-ui-library`, `prototype` | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | MIT | both | the rest of this repo is bundled |
| `impeccable` | pbakaus/impeccable | 85c3eeb74b44bf31aa9a3e88f29d92eb166b41c1 | Apache-2.0 | both | its live mode drives a browser; own projects only |
| `deprecation-and-migration` | addyosmani/agent-skills | 57d90c8b288b6d87787e6451f24af6e095ef4488 | MIT | both | only this skill: the repo's others repeat build-studio's rules |
| `find-skills` | vercel-labs/skills | 48b26c69ffee94fe2208b77230204f5200d76a80 | MIT | codex | built into Claude sessions |

## Plugins

Claude Code plugins: `claude plugin marketplace add <marketplace repo>`, then `claude plugin install <plugin>@<marketplace>`. Without the `claude` CLI, type the same as `/plugin marketplace add …` and `/plugin install …`. Plugins follow their marketplace's own updates. Codex: not installed (Codex reads only the plain skills above).

| Plugin | Marketplace | Marketplace repo | License | Notes |
|---|---|---|---|---|
| `engineering` | knowledge-work-plugins | anthropics/knowledge-work-plugins | Apache-2.0 | its MCP connectors (Slack, Linear and others) stay off until signed in |
| `modern-web-guidance` | claude-plugins-official | anthropics/claude-plugins-official | Apache-2.0 | |
| `cloudflare` | claude-plugins-official | anthropics/claude-plugins-official | Apache-2.0 | its MCP needs a Cloudflare sign-in |

## Built in

No install: `claude-api`, `anthropic-skills` (docx, xlsx, pptx, pdf, mcp-builder, web-artifacts-builder, theme-factory, skill-creator) come with Claude.

## Bundled

Copies in `references/vendor/`, refreshed by the weekly check: the upstream folder is copied whole and its `SKILL.md` renamed to `<folder>.md`.

| Folder | Repo | Pin | Upstream path | License |
|---|---|---|---|---|
| ponytail | DietrichGebert/ponytail | ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 | skills/ponytail | MIT |
| ponytail-review | DietrichGebert/ponytail | ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 | skills/ponytail-review | MIT |
| ponytail-audit | DietrichGebert/ponytail | ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 | skills/ponytail-audit | MIT |
| ponytail-debt | DietrichGebert/ponytail | ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 | skills/ponytail-debt | MIT |
| ponytail-gain | DietrichGebert/ponytail | ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 | skills/ponytail-gain | MIT |
| ponytail-help | DietrichGebert/ponytail | ebd8654c2c627f721eb8f9c0d1bd4090a29f9e10 | skills/ponytail-help | MIT |
| emil-design-eng | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/emil-design-eng | MIT |
| apple-design | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/apple-design | MIT |
| animate | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/animate | MIT |
| review-animations | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/review-animations | MIT |
| improve-animations | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/improve-animations | MIT |
| find-animation-opportunities | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/find-animation-opportunities | MIT |
| animation-vocabulary | emilkowalski/skills | f2a50de0df80919bea4a498af1c7d2b38bce5ebf | skills/animation-vocabulary | MIT |
| click-path-audit | affaan-m/ECC | 4adeee6732a12d1540f49a4d50a38ce8c97f9a53 | skills/click-path-audit | MIT |
| claude-automation-recommender | anthropics/claude-plugins-official | e599fbcef8b361848e833ec5e3f5de10f450dac7 | plugins/claude-code-setup/skills/claude-automation-recommender | Apache-2.0 |

## Frozen

Bundled copies kept at an older upstream commit on purpose; the weekly check skips them. Revisit by hand.

| Folder | Repo | Pin | Upstream file | Why frozen |
|---|---|---|---|---|
| design-taste-frontend | Leonxlnx/taste-skill | eaf4067581e6098837f5ca08ee535670b8a9a0b9 | skills/taste-skill/SKILL.md | upstream became a script-driven skill (node scripts and assets); bundling only its text would break it |

## Never installed automatically

Each is offered only when its row in section 8 applies, with its own yes (section 8 skill gap check, step 4).

| Route | Why |
|---|---|
| `honeycomb` | needs a paid account; registers tool hooks |
| `vinktar` | young project with a remote MCP |
| `figma` | no license file; needs a Figma account |
| `auth0` | only for projects that use Auth0 |
| `brightdata-plugin` | paid scraping service |
| `academic-work` | the owner's private plugin |
| `archify` | on request only (tt-a1i/archify @3dccf81688933b5a019b2487c806ccf2c54e840b, Apache-2.0 or MIT; `-s archify`, not `archify-pr`): runs Node and headless Chrome on every use and a background update check to tt-a1i.github.io (set ARCHIFY_UPDATE_CHECK_DISABLED=1 and ARCHIFY_UPDATE_NOTICE_DISABLED=1 first); its default mode offers explainer pages, and its update notice points to remote instructions to ignore |
| `obscura` | on request only (h4ckf0r0day/obscura @2a79d28c6cca58949a96f54c859be32d075ee3e2, v0.2.8, Apache-2.0): a prebuilt Rust binary with no build attestation, so the user downloads the standard Windows/macOS/Linux build (not `-stealth`) from its releases page, checks it against `SHA256SUMS`, and registers it with `claude mcp add obscura --scope user -- <path to obscura> mcp`. A security review of v0.2.8 found no telemetry or update checks and local-only servers. Its stealth build evades bot detection: never use it. It ignores robots.txt unless `--obey-robots` is set; cookies saved with `--storage-dir` are plain text |
| `vibe-wise` | learning mode (you design, Claude explains and writes); install with `/plugin install vibe-wise@anthropic-plugin-directory` when you want it; its session hook needs Python 3 |
| superpowers, gstack, code-simplifier and code-review plugins | rejected: session hooks that override this skill's routing, global settings edits, unpinned clones, reviewers pinned to other models, or duplicates of build-studio's own rules |
| `context7` | its hosted MCP (mcp.context7.com) refuses requests without a sign-in, and both the claude.ai Context7 connector and the context7 plugin sign in to it, so either needs a Context7 account (G3). Once signed in, use whichever copy is connected; to add the plugin, with a yes, `claude plugin install context7@claude-plugins-official`. Sends the library name and the query text |
| `xmemo`, `linkedin-skills` | optional plugins from the owner's own setup, used only when already installed |
| Astryx, Playwright Test Agents, 21st.dev, headroom-ai | per project, added to that project only |
| claude-mem, headroom proxy or hooks, OmniRoute, ECC hooks | rejected: they log tool calls, write memory without a yes, or reroute Claude's own model calls |
