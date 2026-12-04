# Skill inspection: 2026-12-04

Scope: the skills in the two screenshots, plus competitor skills. Each skill is judged with data from registries that publish analytics.

## Analytics sources used

| Source | Data it gives |
|---|---|
| skills.sh | Install counts from CLI telemetry. Security audits (Gen Agent Trust Hub, Socket, Snyk). |
| Tessl registry | Review score, quality %, eval impact against a no-skill baseline, Snyk scan. |
| GitHub | Stars, license, fork status. |
| JetBrains SkillsBench tests | Independent paired A/B token and cost tests. |

Note: Install counts and stars show popularity, not quality. Use them to find candidates. Rank with Tessl evals and independent tests.

## Summary

| Skill | Verdict | Main reason |
|---|---|---|
| context-mode (mksglu) | **Test first** | Cuts input tokens, which is most of the bill. Strong adoption. It overlaps with `input-router`. |
| markdown-tools (daymade) | **Test** | Best Tessl data in the set (92 review, 7.63x eval). Security scan passed. |
| prompt-optimizer (daymade) | **Test** | Eval 96% impact. Security scan passed. |
| token-efficiency (rohitg00/pro-workflow) | **Test, low priority** | Clean security scans. Quality 76%. Savings claim not verified. Mostly output-side. |
| Superpowers (obra) | **Keep and measure** | Already in this environment. MIT. Largest adoption. |
| meeting-minutes-taker (daymade) | **Review before use** | Strong eval (96%), but Tessl marks the fork copy "Critical". |
| Caveman | **Low priority** | Measured cut is 8.5% of output tokens. Adds input tokens each turn. |
| token-optimizer (alexgreensh) | **Do not install yet** | Snyk Fail and Socket Warn. Noncommercial license. Overlaps `savings-proof`. |
| skills-search (daymade) | **Use find-skills instead** | Tessl marks it "Critical". It runs `npx` commands. |
| transcript-fixer (daymade) | **Reject unless needed** | "Critical" flag. Needs a GLM API key and sends text to an outside service. |
| pdf-creator, ppt-creator (daymade) | **Skip** | Anthropic `pdf`, `pptx` and `create-deck` are already available. Weaker scores. |
| rtk (competitor) | **Reject** | JetBrains measured 7.6% more cost at low effort and no saving at high effort. |

## Details: token-saving skills (screenshot 1)

| Skill | Installs (skills.sh) | Stars | Tessl | Security | License | Independent data |
|---|---|---|---|---|---|---|
| token-efficiency (pro-workflow) | 310 | 3.0K (repo) | Quality 76% | Trust Hub, Socket, Snyk: Pass | not shown | None. The 40 to 60% claim is not verified. |
| Caveman | 664.8K (skill) | 124.8K | not listed | not shown | Apache-2.0 / MIT | JetBrains: −8.5% output tokens. The 65% claim is output-only and best case. |
| token-optimizer (alexgreensh) | 1.2K | 3.2K | not listed | Trust Hub Pass, **Socket Warn, Snyk Fail** | **PolyForm Noncommercial** | None. It is an audit tool, so it does not cut tokens by itself. |
| context-mode | 1M npm downloads | 34.8K | not listed | not shown | **ELv2** (source-available) | None. The 60 to 98% context savings are vendor figures. |
| Superpowers | 4.2M (15 skills) | 332.6K | not listed | not shown | MIT | The 12-session test (6 per arm) is too small to trust. Superpowers 6 claims about 50% less run time. |

### Notes per skill

1. **context-mode.** It runs big tool output in a sandbox and keeps only a summary in context. It stores session history in SQLite with full-text search. This targets input tokens, which matter most. It does the same job as `input-router`, so test them against each other. Use `/context-mode:ctx-stats` to measure. ELv2 allows personal and internal use. It does not allow you to sell it as a hosted service.
2. **token-efficiency.** It is a prompt with rules: no flattery, tool-call budgets, one-pass coding, read before write. Patterns come from `drona23/claude-token-efficient` (MIT). Test the original against this copy. Expect a result close to Caveman, because both mostly cut output.
3. **token-optimizer.** It audits `CLAUDE.md`, skills, MCP servers and memory files for wasted context. It also checkpoints before auto-compact. You must read the Snyk finding before you install it. The license does not allow commercial use.
4. **Caveman.** Output tokens are only 0.6 to 2.5% of a typical bill, so the total saving is small. Its separate compress tool for `CLAUDE.md` is the more useful part. Test that tool with the memory system.
5. **Superpowers.** It is already installed in this session. Measure the rework it saves in the Phase 3 benchmark.

## Details: daymade skills (screenshot 2)

Note: `fernandezbaptiste/claude-code-skills` is a **fork** of `daymade/claude-code-skills` (80 commits against 2,284). Use the upstream `daymade` repository. The Tessl scores below are for the fork copies. The "Critical" flags can differ on upstream. Check upstream before you install.

| Skill | Tessl review / quality | Tessl eval (impact, multiplier) | Security | Installs (daymade, skills.sh) | Needs |
|---|---|---|---|---|---|
| markdown-tools | 92 / 95% | 84%, 7.63x | Passed | 169 | pymupdf4llm, markitdown, pandoc |
| meeting-minutes-taker | 93 / 93% | 96%, 1.60x | **Critical** | 1.6K | Optional transcript-fixer, markitdown |
| prompt-optimizer | 82 / 79% | 96%, 1.62x | Passed | 2.2K | Nothing |
| skills-search | 86 / 86% | 86%, 2.52x | **Critical** | 1.5K | `npx @daymade/ccpm` |
| transcript-fixer | 75 / 94% | Not run | **Critical** | 3.1K | uv, **GLM API key** (open.bigmodel.cn) |
| ppt-creator | 75 / 74% | 80%, 1.37x | Passed | 2.1K | python-pptx, pandas, matplotlib |
| pdf-creator | 73 / 92% | Not run | Passed | 1.1K | weasyprint, Chinese fonts |

### Notes per skill

1. **markdown-tools.** It turns PDF, DOCX and PPTX into Markdown. Markdown costs fewer tokens than reading the raw file. It works on Linux, unlike the Windows-only Poppler path in `input-router`. Best candidate in this set.
2. **prompt-optimizer.** It rewrites vague prompts into EARS-format specs. This can raise accuracy and cut rework. Compare it with `grill-me` (number 2 by installs on skills.sh).
3. **meeting-minutes-taker.** Strong eval. Read the full skill and the reason for the "Critical" flag before use.
4. **skills-search.** It installs through a third-party registry with `npx`. `find-skills` (Vercel, number 1 by installs) does the same job with less risk.
5. **transcript-fixer.** It sends transcript text to an outside AI service. Use it only if you need transcript repair and accept that data flow.
6. **pdf-creator and ppt-creator.** They give no clear gain over the Anthropic `pdf`, `pptx` and `create-deck` skills that are already available.

## Competitors checked

| Competitor | Against | Result |
|---|---|---|
| rtk (Rust Token Killer) | context-mode, input-router | JetBrains: +7.6% cost at low effort (p=0.004), no change at high effort. It only sees Bash output. Reject. |
| find-skills (Vercel) | skills-search | Number 1 by installs. Prefer it. |
| drona23/claude-token-efficient | token-efficiency | Original source of the rules. Test both. |
| Anthropic pdf, pptx, create-deck | pdf-creator, ppt-creator | Already available. Keep them. |
| grill-me (Matt Pocock) | prompt-optimizer | Test both for accuracy gain. |

## Next steps

1. Read the Snyk finding for token-optimizer and the "Critical" reasons for the daymade skills on upstream.
2. Add context-mode, markdown-tools, prompt-optimizer and token-efficiency to the Phase 3 benchmark.
3. Test context-mode against `input-router` on the same tasks.

## Sources

- [skills.sh: token-efficiency](https://skills.sh/rohitg00/pro-workflow/token-efficiency) and [Tessl: token-efficiency](https://tessl.io/registry/skills/github/rohitg00/pro-workflow/token-efficiency)
- [skills.sh: token-optimizer](https://skills.sh/alexgreensh/token-optimizer/token-optimizer) and [GitHub: token-optimizer](https://github.com/alexgreensh/token-optimizer)
- [GitHub: context-mode](https://github.com/mksglu/context-mode) and [Better Stack: context-mode](https://betterstack.com/community/guides/ai/context-mode-mcp/)
- [skills.sh: caveman](https://skills.sh/juliusbrussee/caveman), [GitHub: caveman](https://github.com/JuliusBrussee/caveman) and [JetBrains: caveman test](https://blog.jetbrains.com/ai/2026/07/speak-to-ai-agents-like-cavemen-tosave-tokens/)
- [skills.sh: superpowers](https://skills.sh/obra/superpowers), [GitHub: superpowers](https://github.com/obra/superpowers) and [Superpowers 6](https://blog.fsck.com/2026/06/15/Superpowers-6/)
- [MindStudio: 5 skills benchmarked](https://www.mindstudio.ai/blog/5-claude-code-skills-cut-token-costs-70-percent-benchmarked)
- [Tessl: fernandezbaptiste/claude-code-skills](https://tessl.io/registry/skills/github/fernandezbaptiste/claude-code-skills), [skills.sh: daymade](https://skills.sh/daymade/claude-code-skills) and [GitHub: daymade](https://github.com/daymade/claude-code-skills)
- [JetBrains: rtk test](https://blog.jetbrains.com/ai/2026/07/rtk-claude-code-token-savings/)
