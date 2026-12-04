# Claudio Repo Outline: Research Plan for the Best Skills

Date: 2026-12-04
Target repository: `augustojse/token-saving-mods` (cloud use)
Status: Research plan. The research is not done yet. The candidate data in this file comes from a first scan and must be checked in Phase 2.

---

## 1. Goal

Find the set of skills and plugins that gives the best result in a Claude Code cloud repository. "Best" means the skill improves one or more of these four areas without making the others worse:

| Area | What we measure |
|---|---|
| Token efficiency | Input, output and cache tokens per task. Cost per task. |
| Utility and function | The skill does a job that no other installed skill or mod does. |
| Response accuracy | Tasks pass tests. Claims are correct. Fewer retries. |
| Conciseness | Shorter replies with the same information. Less code for the same function. |

Memory keeping and cataloguing is a required area. The memory system must store data efficiently, keep it organized, and have failsafes against data loss and data corruption.

---

## 2. Scope and rules

1. Search all skill sources. Do not limit the search to known names.
2. Include **ponytail** and **graphify** in the evaluation.
3. Test other high-impact skills **before** ponytail and graphify. Section 7 gives the order.
4. Include new skills if the data shows that they do a better job than known skills.
5. Do not add a skill that only repeats what an existing mod in this repo already does (see Section 3).
6. Use measured data. Do not accept a vendor's claim without an independent test or our own test.
7. Judge candidates with skill registries that publish analytics: skills.sh (installs, security audits), Tessl (review score, quality %, eval impact, Snyk scan) and GitHub (stars, license, fork status). Use installs and stars to find candidates. Use evals and independent tests to rank them.
8. If a skill repository is a fork, use the upstream repository.

---

## 3. Starting point: what the repo already has

The repo is a plugin marketplace with nine token-saving mods. A new skill must add value on top of these:

| Existing mod | Job | Overlap risk with |
|---|---|---|
| `input-router` | Haiku reads big files and connector results first | Context-compression skills |
| `effort-optimizer` | Picks the effort level per prompt | Effort or "think less" skills |
| `model-router` | Moves subagent tasks to cheaper models | Model-routing skills |
| `cache-clock` | Shows prompt-cache time left | None known |
| `handoff` | Writes a handoff near 250k tokens | Session-memory and handoff skills |
| `research-router` | Shortens web research | Research and summary skills |
| `efficient-browser-use` | Shrinks browser screenshots | Browser skills |
| `mods` | On/off switchboard | None known |
| `savings-proof` | Shows tokens saved | Benchmark tooling (we can reuse it) |

### Cloud constraints found in the scan

These constraints change which skills can work. Every candidate must pass them.

1. **Cloud sessions run on Linux.** The mods were built for Windows and PowerShell 5.1. Some mods can fail in the cloud. Skills must work on Linux.
2. **The container is temporary.** It is deleted after a period of no activity. Data in `~/.claude/` (for example `~/.claude/projects/<path>/memory/`) is lost with the container. **Cloud memory must be stored in the repository and committed to git.**
3. **Network access is limited** by the environment policy. A skill that calls an outside API can fail.
4. **Settings come from `.claude/settings.json`** in the repo (`extraKnownMarketplaces` and `enabledPlugins`). New skills must install from that file.

---

## 4. Research questions

| ID | Question |
|---|---|
| RQ1 | Which skills give the largest measured cut in **total** billed tokens (not only output tokens) on real tasks? |
| RQ2 | Which skills raise the pass rate or the correctness of answers? |
| RQ3 | Which skills make replies and code shorter without loss of information? |
| RQ4 | Which memory system stores, organizes and finds project knowledge with the smallest token cost per session? |
| RQ5 | Which memory design survives container loss, bad writes, merge conflicts and wrong entries? |
| RQ6 | Which cataloguing tool (index, knowledge graph) cuts code-search tokens the most? |
| RQ7 | Which skills conflict with each other or with the existing mods? |
| RQ8 | What is the best combined set, and what is its total token overhead at session start? |

Note: Output tokens are a small part of a Claude Code bill. One source puts them at 0.6 to 2.5 percent of billed tokens. Skills that cut **input and context** tokens have more possible impact. Weight RQ1, RQ4 and RQ6 high.

---

## 5. Sources to search

Search every source. Record each skill found in the candidate register (Section 9).

### 5.1 Registries and marketplaces

| Source | Why |
|---|---|
| skills.sh (Vercel registry and leaderboard) | Install counts from CLI telemetry. Large index. |
| Skillselion leaderboard | Ranked lists and growth data. Commercial, so check its numbers. |
| claudemarketplaces.com, claudepluginhub.com | Plugin and skill listings |
| tessl.io registry | Skill files and versions |
| smithery.ai, skillsdirectory.com, skillsmp.com | Extra listings |
| Anthropic official skills and plugins (`anthropics/skills`, official marketplace) | Trusted baseline |
| Claude Code built-in features (auto-memory, checkpoints, `/compact`) | Find what needs no skill |

### 5.2 Benchmarks and independent tests

| Source | Why |
|---|---|
| JetBrains AI blog (SkillsBench A/B tests) | Paired tests of ponytail and caveman |
| Scott Logic blog | Critique of ponytail benchmark method |
| The New Stack, Better Stack, Implicator | Independent token tests |
| Each project's own "honest numbers" files | Vendor data with its limits |

### 5.3 Community signal

1. GitHub: stars, issues, last commit date, open security reports.
2. Reddit and Hacker News threads: reports of failures and conflicts.
3. Claude Code GitHub issues: feature requests that show gaps (for example built-in memory sync).

### 5.4 Search terms

Use these terms in each source:

- Token: `token`, `context`, `compress`, `concise`, `terse`, `output length`, `lazy`, `YAGNI`
- Accuracy: `verification`, `test-driven`, `debugging`, `review`, `grill`, `clarify`
- Memory: `memory`, `remember`, `persistent`, `knowledge base`, `journal`, `recall`, `session`
- Cataloguing: `index`, `graph`, `catalog`, `map`, `AST`, `semantic search`, `codebase`
- Safety: `backup`, `restore`, `sync`, `snapshot`, `rollback`

---

## 6. Candidate longlist (from the first scan)

All data in this section is **unverified**. Phase 2 must check each line.

### 6.1 Token efficiency and conciseness

| Candidate | Claim | Independent data found | First note |
|---|---|---|---|
| **ponytail** (DietrichGebert/ponytail) | "Lazy senior developer". Writes less code. Commands: `/ponytail`, `-review`, `-audit`, `-debt`, `-gain`, `-help`. | JetBrains, 80 paired tasks: −15% code, −10.3% cost, −11% time. Vendor claim (−22% tokens) used n=4 on 12 tasks. Scott Logic found method issues. | Real but modest gain. Band display needs Claude Code 2.1.290+. |
| **caveman** (JuliusBrussee/caveman) | Terse replies. Advertised −65%. | JetBrains: −8.5% output tokens. Implicator: −12 to −23% output. Adds about 1 to 1.5k input tokens per turn. | Output only. Check if net savings are positive in long sessions. |
| caveman compress tool | Compresses memory files such as `CLAUDE.md` | Not tested yet | Input-side saving. Test with the memory system. |
| Code index tools (to find in Phase 1) | Semantic or AST code search | Not tested yet | Compare with graphify. |
| context-mode (mksglu) | Runs big tool output in a sandbox. 60 to 98% context saving (vendor). | None. 34.8K stars, 1M npm downloads. ELv2 license. | Input-side. Test against `input-router`. See `research/skill-inspection-2026-12-04.md`. |
| token-efficiency (rohitg00/pro-workflow) | 40 to 60% less waste (claim) | None. Tessl quality 76%. Security scans pass. | Mostly output-side. |
| token-optimizer (alexgreensh) | Audits context waste | None. Snyk Fail, Socket Warn. PolyForm Noncommercial. | Do not install until the Snyk finding is read. |
| rtk | 60 to 90% less command output (claim) | JetBrains: +7.6% cost at low effort, no saving at high effort. | Rejected. |

### 6.2 Accuracy and function

| Candidate | Claim | First note |
|---|---|---|
| superpowers: `verification-before-completion` | Requires proof before "done" claims | Already available in this environment. Measure its effect. |
| superpowers: `systematic-debugging`, `test-driven-development` | Structured fixing and testing | Already available. Measure token cost against pass-rate gain. |
| `grill-me` (Matt Pocock) | Asks clarifying questions before work | Number 2 by installs (August 2026). Check if it cuts rework. |
| `find-skills` (Vercel Labs) | Finds and installs other skills | Number 1 by installs. Useful as a Phase 1 search tool. |
| `code-review`, `simplify`, `claude-md-improver` | Review and `CLAUDE.md` quality | Already available. Measure effect. |

### 6.3 Memory and cataloguing

| Candidate | Type | First note |
|---|---|---|
| **graphify** (Graphify-Labs/graphify, PyPI `graphifyy`) | Knowledge graph of code, docs, images. Writes `graphify-out/GRAPH_REPORT.md` and `graph.json`. Optional PreToolUse hook makes Claude check the graph before Glob and Grep. | Code is parsed locally with tree-sitter. **Docs, papers and images are sent to the Claude API.** Needs Python 3.10+. Check privacy and cloud network access. |
| claude-mem (thedotmack) | Captures session actions, compresses them, injects them later | License listed as AGPL-3.0 plus PolyForm Noncommercial. **Check before use.** Stores data locally, which is lost in the cloud unless moved to the repo. |
| ourmem | Memory across sessions, projects and machines | Check where data is stored and if the cloud can reach it. |
| `remember` (alirezarezvani/claude-skills) | Explicit memory writer with duplicate checks | Small and explicit. Good fit for a git-backed design. |
| persistent-memory (ropl-btc) | Memory files in the workspace | Workspace storage fits the cloud. |
| claude-remember (Digital-Process-Tools) | Continuous memory | Check format and size growth. |
| claude-memory-sync | Back up and restore memory to a git repo | Possible failsafe layer. |
| memory-mcp | Commits on every memory save | Possible failsafe layer. Check commit noise. |
| `productivity:memory-management` | Two tiers: `CLAUDE.md` plus a `memory/` folder | Already available. Simple baseline. |
| `desktop-commander:knowledge-base` | Markdown knowledge base with an index | Already available. Cataloguing baseline. |
| Claude Code built-in auto-memory | Native memory in `~/.claude/projects/.../memory/` | Lost with the cloud container. Baseline only. |

---

## 7. Priority order

Test in this order. Higher-impact areas go first. Ponytail and graphify are in the plan but come after the higher-impact work.

| Order | Area | Reason |
|---|---|---|
| 1 | **Memory system and failsafes** | Required. Cloud containers lose local data. Every later test benefits from stable memory. |
| 2 | **Context and input-token reduction** (code index, memory compression, context loading) | Input tokens are most of the bill. |
| 3 | **Accuracy skills** (verification, debugging, TDD, clarifying questions) | Wrong answers cost more tokens in retries. |
| 4 | **New high-impact skills found in Phase 1** | Any skill with strong data enters here, before the named ones. |
| 5 | **graphify** | Cataloguing and search saving. Tested after the general code-index options so that it has a fair comparison. |
| 6 | **ponytail** | Measured gain is real but modest (about −10% cost). |
| 7 | **Output-only conciseness** (caveman and similar) | Smallest share of the bill. |

Note: If Phase 1 finds that graphify is the best code-index option, move graphify into position 2.

---

## 8. Research phases

### Phase 1: Discovery (search wide)

1. Run each search term from Section 5.4 in each source from Section 5.1.
2. Run `find-skills` to get its suggestions.
3. Record every candidate in the register (Section 9). Record the source and the date.
4. Remove exact duplicates and forks that are behind their main repository.
5. Tag each candidate with its area: token, accuracy, conciseness, memory, catalog, other.

Result: A longlist of all candidates.

### Phase 2: Screening (gate checks)

A candidate must pass **every** gate. If a candidate fails a gate, record the reason and stop.

| Gate | Pass condition |
|---|---|
| G1 License | Allows our use. Flag AGPL and noncommercial terms. |
| G2 Security | Read the full `SKILL.md`, hooks and scripts. No hidden network calls. No secret reads. No unsafe shell commands. |
| G3 Linux and cloud | Works on Linux in an ephemeral container with limited network. |
| G4 Maintenance | A commit in the last 6 months, or the skill is small and stable. |
| G5 Privacy | Data sent to outside services is known and acceptable. |
| G6 No duplication | Does not only repeat an existing mod or an already chosen skill. |
| G7 Evidence | Has data, or can be tested in our benchmark. |

Result: A shortlist of about 10 to 20 candidates.

### Phase 3: Benchmark (measure)

1. Build a fixed task set of 20 to 30 tasks from this repo. Use a mix:
   - Small edits (change a mod setting, fix a typo in a README).
   - Bug fixes in the TypeScript hooks.
   - New feature work (a small new mod).
   - Questions about the codebase ("Where does `model-router` log its picks?").
   - Multi-session tasks that need memory (start in session 1, finish in session 2).
2. Run each task with no skill (baseline) and with the skill. Use paired runs.
3. Run each pair at least 3 times. Use the same model and effort level.
4. Record the metrics in the table below.
5. Use `savings-proof` logs and the session token counts as the data source.

| Metric | How to measure |
|---|---|
| Input tokens, cache read, cache write | Session usage data |
| Output tokens | Session usage data |
| Cost per task | Tokens multiplied by the price table |
| Time per task | Start to end |
| Pass rate | Tests pass, or a checklist per task |
| Accuracy of answers | Rubric score 0 to 5 by a separate judge run, checked by a person for 20% of cases |
| Reply length | Words per final reply |
| Code size | Lines added and removed |
| Session-start overhead | Tokens added to the context by the skill before the first prompt |
| Memory recall | Correct facts recalled in session 2, out of facts stored in session 1 |

Note: Small task sets give unreliable results. The ponytail vendor benchmark used n=4 and received criticism. Use at least 20 tasks and 3 runs per pair.

### Phase 4: Scoring

Score each shortlisted skill with this rubric.

| Criterion | Weight | Score 0 to 5 |
|---|---|---|
| Total token and cost reduction | 30% | 0 = more cost, 5 = more than 25% saving |
| Accuracy and pass rate | 25% | 0 = lower, 3 = same, 5 = clearly higher |
| Utility (unique function) | 15% | 0 = duplicate, 5 = fills a clear gap |
| Conciseness (replies and code) | 10% | 0 = longer, 5 = much shorter with no lost information |
| Cloud fit and safety | 10% | Gate results and runtime errors |
| Session-start overhead | 10% | 0 = more than 5k tokens, 5 = less than 500 tokens |

Note: A skill that lowers accuracy gets a final score of 0. Accuracy is a hard limit.

### Phase 5: Combination test

1. Put the top skills from each area together.
2. Run the full task set with the combined set.
3. Check for conflicts. Examples: two skills that both control reply style, or two hooks on the same event.
4. Remove the skill with the lowest score from each conflict.
5. Measure the total session-start overhead of the combined set.

Result: The final recommended set.

### Phase 6: Rollout

1. Add the chosen marketplaces and plugins to `.claude/settings.json`.
2. Add the memory system files and failsafes (Section 10) to the repo.
3. Write one short section per skill in `README.md`.
4. Run the task set once more in a fresh cloud session to confirm the result.
5. Schedule a review every 3 months. New skills appear fast.

---

## 9. Candidate register (template)

Use one row per candidate. Keep this table in `research/candidates.md` during the research.

| Name | Source URL | Area | Gates G1–G7 | Tokens Δ | Accuracy Δ | Overhead | Score | Decision |
|---|---|---|---|---|---|---|---|---|
| ponytail | | conciseness | | | | | | |
| graphify | | catalog | | | | | | |
| | | | | | | | | |

---

## 10. Memory system: requirements and failsafes

This is the most important part of the plan. A memory skill that loses or corrupts data does more harm than no memory.

### 10.1 Storage requirements

| ID | Requirement |
|---|---|
| M1 | Store memory **inside the repository** (for example `.claude/memory/`) and commit it to git. Local-only memory is lost when the cloud container is deleted. |
| M2 | Use plain Markdown or JSON. A person must be able to read and fix it without a tool. |
| M3 | Use **two tiers**: a short index file that loads every session, and detail files that load only when needed. |
| M4 | Set a size limit on the index (for example 2k tokens). Measure it at session start. |
| M5 | Give each entry a fixed format: ID, date, type, short fact, source, last confirmed date. |
| M6 | Use fixed types: `decision`, `convention`, `preference`, `fact`, `todo`, `glossary`. |
| M7 | Check for duplicates before each write. Update an entry, do not add a second copy. |
| M8 | Mark entries as stale after a set time without confirmation. Review stale entries, do not delete them automatically. |

### 10.2 Cataloguing requirements

| ID | Requirement |
|---|---|
| C1 | Keep one catalog file that lists every memory file and every topic, with one line each. |
| C2 | Link entries to the code files they describe. |
| C3 | If graphify or a code index is chosen, store its output path in the catalog. Do not copy its content into memory. |
| C4 | Rebuild the catalog from the files with a script. Never edit the catalog only by hand. |

### 10.3 Failsafes

| ID | Risk | Failsafe |
|---|---|---|
| F1 | Container deleted before memory is saved | Commit and push memory at the end of each task. Use a Stop or SessionEnd hook to warn if memory has changes that are not committed. |
| F2 | A write fails half-way and corrupts a file | Write to a temporary file, check it, then rename it over the old file (atomic write). |
| F3 | A file has a bad format | Validate every file against a schema at session start. If a file fails, load the last good version from git and report the problem. |
| F4 | A wrong or harmful entry is added | Keep an append-only change log (`memory/journal.md`). Every change is a git commit, so you can restore any earlier version. |
| F5 | Two sessions change memory at the same time | Use one file per entry or per topic, so that git merges cleanly. On a merge conflict, keep both versions and flag them for review. |
| F6 | Secrets or personal data enter memory | Scan each write for keys, tokens and personal data. Block the write if a match is found. |
| F7 | Memory grows too large and costs tokens | Enforce the index size limit (M4). Move old detail into an archive folder that does not load at start. |
| F8 | The repo or the branch is lost | Keep a second copy on a separate branch or a private backup repo (for example with claude-memory-sync). Use the 3-2-1 rule: 3 copies, 2 locations, 1 off the main branch. |
| F9 | The memory skill itself breaks | Memory must still be readable as plain files. Claude can read them with no skill installed (M2). |
| F10 | A restore does not work when needed | Test a restore each month: delete the memory folder in a test branch, restore it, and compare. |

### 10.4 Memory test cases for Phase 3

1. Store 20 facts in session 1. Start a fresh container. Count the facts recalled in session 2.
2. Stop a write half-way. Check that the old file is still valid.
3. Put a bad line in a memory file. Check that the session detects it and restores the file.
4. Run two sessions that change memory. Merge the branches. Check for lost entries.
5. Try to store a fake API key. Check that the write is blocked.
6. Add 500 entries. Measure the tokens loaded at session start.

---

## 11. Risks to the research

| Risk | Action |
|---|---|
| Vendor numbers are too high | Use only independent or our own paired tests for the score. |
| Install counts show popularity, not quality | Use install counts only to find candidates, not to rank them. |
| Benchmarks with few tasks give noise | Use 20+ tasks and 3+ runs per pair. |
| Skills change often | Record the version and date of each test. |
| A skill sends repo data outside | Gate G5. Read the code before any test. |
| Existing mods fail on Linux | Test the existing mods in the cloud first, so that their failures do not hide skill results. |

---

## 12. Deliverables

1. `research/candidates.md`: the full candidate register.
2. `research/benchmark/`: the task set, the run scripts and the raw results.
3. `research/results.md`: scores, the final set and the reasons.
4. `.claude/memory/`: the memory system with the failsafes from Section 10.
5. An updated `.claude/settings.json` that installs the final set.
6. An updated `README.md` with one section per chosen skill.

---

## 13. Sources from the first scan

- [Graphify on GitHub (Graphify-Labs)](https://github.com/Graphify-Labs/graphify)
- [Graphify mirror (safishamsi)](https://github.com/safishamsi/graphify)
- [graphifyy on PyPI](https://pypi.org/project/graphifyy/)
- [JetBrains: ponytail skill tested](https://blog.jetbrains.com/ai/2026/07/ponytail-skill-claude-tested/)
- [Scott Logic: ponytail, YAGNI and the problem with prompt benchmarks](https://blog.scottlogic.com/2026/06/16/ponytail-yagni-and-the-problem-with-prompt-benchmarks.html)
- [ponytail on Claude Marketplaces](https://claudemarketplaces.com/skills/DietrichGebert/ponytail/ponytail)
- [JetBrains: caveman token test](https://blog.jetbrains.com/ai/2026/07/speak-to-ai-agents-like-cavemen-tosave-tokens/)
- [The New Stack: caveman mode token savings](https://thenewstack.io/caveman-mode-token-savings/)
- [Implicator: caveman cuts output 20%](https://www.implicator.ai/caveman-claude-code-skill-cuts-output-20-your-bill-barely-notices-2/)
- [caveman HONEST-NUMBERS](https://raw.githubusercontent.com/JuliusBrussee/caveman/main/docs/HONEST-NUMBERS.md)
- [Better Stack: caveman LLM guide](https://betterstack.com/community/guides/ai/caveman-llm/)
- [DataCamp: claude-mem guide](https://datacamp.com/tutorial/claude-mem-guide)
- [claude-mem backup and restore](https://www.greptile.com/grepository/thedotmack/claude-mem/docs/backup-and-restore)
- [remember skill (alirezarezvani)](https://claudemarketplaces.com/skills/alirezarezvani/claude-skills/remember)
- [persistent-memory skill (ropl-btc)](https://claudemarketplaces.com/skills/ropl-btc/agent-skills/persistent-memory)
- [claude-remember (Digital-Process-Tools)](https://github.com/Digital-Process-Tools/claude-remember)
- [claude-memory-sync plugin](https://gagoar.github.io/claude-memory-sync)
- [DEV: Claude Code under version control](https://dev.to/heysash/putting-claude-code-under-version-control-configs-since-july-memory-since-april-29b1)
- [Claude Code checkpointing docs](https://code.claude.com/docs/en/checkpointing)
- [skills.sh docs](https://www.skills.sh/docs)
- [Vercel: state of agent skills](https://vercel.com/blog/state-of-agent-skills)
- [Skillselion leaderboard](https://skillselion.com/leaderboard)
- [DEV: grill-me passed frontend-design](https://dev.to/skillselion/grill-me-just-passed-anthropics-frontend-design-to-become-the-2-most-installed-claude-code-skill-3fm0)
