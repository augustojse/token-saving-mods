# Claude Code improvements for Linux (Kubuntu): research notes, December 2026

Scope: token savings, speed, dashboards, study tools, research and business tools. User profile: Kubuntu, Pro or Max subscription, terminal and desktop app, accepts popular open-source projects after a quick check.

Status words: **verified** = seen in this repo or in official docs. **claimed** = from a blog or listing, not checked. Star counts and savings percentages are always **claimed**.

## 1. Facts about this repo (verified)

- The pack has nine mods. It was a Mac build, and a Windows layer was added later. On Linux the code ran the Mac branch.
- Mac-only calls found: `sips` (screenshots), `pbcopy` (clipboard), `open` and `open -t` (files), `/bin/zsh` (Firecrawl lookup), `base64 -D` (GNU needs `-d`).
- `/usr/bin/open` on Debian and Ubuntu is `openvt`, a different program. Three call sites used it.
- Already fine on Linux: `awk` scan, `head`, `tail`, `wc`, `grep`, `python3`, `pdftotext` (`/usr/bin` is searched).
- The Linux port is in this branch. It was tested with shell tests (PNG, JPEG, WebP, thumbnail, missing tool, clipboard chain, open) and a syntax check. It has not run inside a live Claude Code session.

Observed risk of Haiku summaries: in the research session, two helper notes were wrong. One said a README did not mention Windows when it did. One said `base64 -i` fails on GNU, and it does not. Keep `/input-router full` in mind for important reads.

## 2. Token and speed tools

| Tool | What it does | Status | Decision |
|---|---|---|---|
| [rtk-ai/rtk](https://github.com/rtk-ai/rtk) | Shortens Bash output with a hook. Claims 60-90% on common commands. A critic says the hook sees only about a fifth of tool output. | claimed | Trial on its own for 1 week. It may overlap with `input-router`. |
| [ryoppippi/ccusage](https://github.com/ryoppippi/ccusage) | Local report of token use from the chat logs. | claimed | Install first. Measure before you change anything. |
| Tool search (`ENABLE_TOOL_SEARCH`) | Loads MCP tool definitions only when needed. One test: first request 27,184 to 9,722 tokens with 5 MCP servers. | claimed | Check the default for your version in the [docs](https://code.claude.com/docs/en/env-vars). |
| `CLAUDE_AUTOCOMPACT_PCT_OVERRIDE`, `CLAUDE_CODE_SUBAGENT_MODEL` | Compact earlier. Cheaper subagent model. | claimed (not on the official pages found) | Verify the names before use. |
| [Fast mode](https://code.claude.com/docs/en/fast-mode) | Lower latency for interactive work at higher cost. Works with a lower effort level. | verified (official) | Use for simple turns. Check how it counts against the subscription limit. |
| Prompt caching | Stable content is cached. `/compact` and a model switch can cost an uncached turn. | verified (official blog) | The `cache-clock` mod shows the countdown. |
| claude-code-router, LiteLLM | Route to cheaper or local models. | claimed | Skip. The saving is for pay-per-token users. |
| code-review-graph, Graphify, token-reducer | Code-graph retrieval for large repos. | claimed | Skip for study work. |
| claude-mem, Mem0 | Extra memory layers. | claimed | Skip. Built-in auto memory exists. |

## 3. Dashboards and Linux desktop

| Tool | Use | Status |
|---|---|---|
| [sirmalloc/ccstatusline](https://github.com/sirmalloc/ccstatusline) | Configurable status line. Powerline themes. | claimed |
| [jarrodwatts/claude-hud](https://github.com/jarrodwatts/claude-hud) | Status line with context, tools, agents, todos. Needs Node 22.18 or newer. | claimed |
| [Maciek-roboblog/Claude-Code-Usage-Monitor](https://github.com/Maciek-roboblog/Claude-Code-Usage-Monitor) | Live burn rate and time to limit in a terminal. | claimed |
| [HuskyDevClub/claude-usage-kde-tracker](https://github.com/HuskyDevClub/claude-usage-kde-tracker) | Plasma 6 panel widget for the usage window. Reads Claude Code credentials. | claimed. Read the code first. |
| AI Quota KDE (tatanlabra) | Panel HUD for several agents. | claimed |
| [AgentDiode](https://discuss.kde.org/t/agentdiode-a-local-ai-coding-agent-status-indicator-for-kde-plasma/48991) | System tray status of coding agents. | claimed |
| OpenTelemetry + Grafana (docker compose) | Cost and token charts. | claimed. Heavy for one user. |

Terminals: Ghostty is the most often recommended for Claude Code on Linux (claimed). No source covered Konsole. Test Konsole first. Image paste on Wayland needs `wl-clipboard`; `xclip` cannot read the Wayland clipboard ([issue](https://github.com/anthropics/claude-code/issues/29204), [KDE report](https://claudeissues.com/issue/59734-bug-image-paste-ctrl-v-silently-fails-on-wayland-xclip-is-blind-to-clipboard-wl)).

## 4. Study tools

| Tool | Use | Status |
|---|---|---|
| [btgaskin/studykit](https://github.com/btgaskin/studykit) | Study plans and adaptive spaced repetition. | claimed |
| [polyphilz/ccflash](https://github.com/polyphilz/ccflash), [lroman242/anki-skill](https://github.com/lroman242/anki-skill) | Make Anki cards through AnkiConnect. Needs Anki running. | claimed |
| Built-in Learning output style, custom styles | Teaching modes; custom styles go in `~/.claude/output-styles/`. | verified (official docs) |
| `docs/study/tutor-output-style.md` (this repo) | Socratic tutor style. Own file, no third-party code. | verified |
| [54yyyu/zotero-mcp](https://github.com/54yyyu/zotero-mcp) | Zotero library for citations. | claimed |
| Obsidian vault + `CLAUDE.md` at the vault root | Notes as plain Markdown files. Many guides; flat folders suggested. | claimed |
| NotebookLM MCP servers | Community servers need Google login data. | claimed. Skip. |

## 5. Research and business tools

| Tool | Use | Status |
|---|---|---|
| [199-biotechnologies/claude-deep-research-skill](https://github.com/199-biotechnologies/claude-deep-research-skill) | Multi-agent research. Citations kept in a file that survives compaction. | claimed |
| [anthropics/knowledge-work-plugins](https://github.com/anthropics/knowledge-work-plugins) | Official plugins: sales, marketing, finance, legal and others. | verified (official repo) |
| [anthropics/skills](https://github.com/anthropics/skills) | Official example skills and the skill format. | verified (official repo) |

Each installed plugin adds skill descriptions to every session. Install only what is used, and disable the rest.

## 6. Security

- Plugins and hooks run with your user rights. Read hooks and scripts before install ([Red Hat guide](https://developers.redhat.com/articles/2026/08/18/securing-claude-code-plug-ins-best-practices-repository-security)).
- Audits report many skills with at least one flaw (Snyk: 36.8% of audited skills; [report](https://snyk.io/blog/toxicskills-malicious-ai-agent-skills-clawhub/)). Treat the figure as indicative.
- Use `permissions.deny` for `~/.ssh`, `~/.aws` and `.env` files (`scripts/linux-setup.sh --apply-settings`).

## 7. Steps that need your computer (not done in this branch)

1. Run `scripts/linux-setup.sh --dry-run`, then the real run.
2. Record a 3-day baseline: `/context` at start, `npx ccusage`.
3. Trial one status line and one usage tool. Keep what you use.
4. Trial RTK alone for 1 week. Keep it only if it saves 10% or more with no loss in quality.
5. Prune plugins that you do not use. Compare `/context` before and after.
6. Install the tutor style and trial one flashcard tool on one calculus unit.
