# Global Thinking Engine

> An AI skill that doesn't just agree with you.
> It checks whether you asked the right question, hunts the strongest counter-argument, then delivers a clear recommendation with risk boundaries, validation methods, and stop conditions.

> **中文说明**：把复杂问题转化为清晰判断、风险边界和下一步行动的决策质量推理引擎。详见 [中文 README](README.md)。

**Current version: v6.0.0** ｜ Invocation name: `thinking-engine`

Official repository: https://github.com/Gerson369/global-thinking-engine
Author and maintainer: Gerson格森 (GitHub: [Gerson369](https://github.com/Gerson369))

Ordinary AI, faced with a complex question, tends to produce a safe "there are pros and cons" answer — or keeps finding reasons that support what you already believe. This engine is not a mental-model showcase. It is a reasoning system constrained by an activation gate, capability routing, evidence checks, adversarial review, and an action loop.

It does not make decisions for you, and it does not guarantee correctness. It reduces the risk of:

- answering the surface question while missing the real one;
- stacking many models without changing the conclusion;
- rationalizing your existing preference;
- ignoring base rates, alternative explanations, second-order effects, and failure paths;
- producing analysis with no next step, metric, or stop condition;
- manufacturing false certainty in medical, legal, or financial domains.

## Quick Overview

```mermaid
flowchart TD
    A[Complex question in] --> B{Activation gate}
    B -->|Simple task| Z[Direct answer / defer to specialist tool]
    B -->|Deep analysis needed| C[Identify the real question]
    C --> D[Classify task and environment]
    D --> E[Select minimum sufficient capabilities]
    E --> F[Evidence and uncertainty checks]
    F --> G[Strongest counter-argument and risk review]
    G --> H[Resolve capability conflicts]
    H --> I[Deliver a clear conclusion]
    I --> J[Experiments, metrics, and stop conditions]
```

## Core Architecture

| Layer | Scale | Question it answers |
|---|---|---|
| Atomic model catalog | 120 models in 12 families | What tools exist |
| Expert Core | 120 evidence-oriented expert capability cards | When to use, how to execute, how to avoid misuse |
| Global Perspectives | 24 on-demand cross-civilizational lenses | What modern analysis tends to miss |

Plus specialist-handoff rules: current medical, legal, financial, scientific, technical, and safety evidence always remains authoritative.

### The 12 capability families

1. Clarity and foundational reasoning — first principles, Occam's razor, steelman, Feynman explanation, map vs. territory
2. Structure and diagnosis — MECE, issue trees, Five Whys, fishbone, Pareto search
3. Systems and complexity — systems thinking, stocks and flows, feedback loops, leverage points, Cynefin
4. Causality and evidence — correlation vs. causation, counterfactuals, falsification, causal DAGs, survivorship bias
5. Probability and forecasting — Bayesian updating, base rates, outside view, Fermi estimation, scenario planning, Monte Carlo
6. Decision economics — opportunity cost, expected value, value of information, reversibility, safety margin
7. Time and strategy — second-order thinking, compounding, path dependence, flywheel, moats
8. Games and organizations — game theory, incentives, principal–agent problems, information asymmetry, BATNA
9. Risk and adversarial review — premortem, red teaming, FMEA, Swiss cheese model, fat tails
10. Execution and adaptation — OODA, PDCA, Build–Measure–Learn, MVP, Kanban WIP limits
11. Innovation and design — design thinking, Double Diamond, Jobs to Be Done, TRIZ, SCAMPER, Six Thinking Hats
12. Learning and metacognition — metacognition, retrieval practice, spacing, deliberate practice, cognitive load

Full catalog: [`references/model-catalog.md`](references/model-catalog.md).

### Global Perspectives 24

An on-demand layer covering values and rights, fairness and legitimacy, care and relational responsibility, historical structure, cultural and interpretive difference, intergenerational stewardship, information loss, computational tractability, and persistent structural contradictions — from Sunzi's strategic configuration and Wang Yangming's unity of knowledge and action to Socratic examination, Aristotelian phronesis, Rawlsian fairness, Ubuntu personhood, dependent origination, hermeneutics, longue-durée history, Shannon's information theory, and dialectical tension. Every card cites its canonical lineage in [`references/global-sources.md`](references/global-sources.md); none claims to represent an entire civilization, and the layer is capped at one card in normal analysis and two in deep analysis.

## When to use it

Consequential personal or career choices, business and product decisions, strategy and competition, complex system diagnosis, forecasting and risk, team/incentive/organization problems, learning and behavior change, fairness and stakeholder conflicts, and problems that need low-cost validation designs.

**Not for** simple factual lookup, translation, rewriting, routine summarization, deterministic calculation, artifact production with a known workflow, or tasks a more specific skill should execute — the activation gate routes those straight through.

## Quick Start

**One-click install (recommended)**

Linux / macOS / WSL / Git Bash:

```bash
curl -fsSL https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.sh | bash
```

Windows PowerShell:

```powershell
irm https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.ps1 | iex
```

**Inspect first, then run (safer)**

Linux / macOS:

```bash
curl -fsSLO https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.sh
cat install.sh
bash install.sh
```

Windows PowerShell:

```powershell
Invoke-WebRequest `
  https://raw.githubusercontent.com/Gerson369/global-thinking-engine/main/install.ps1 `
  -OutFile install.ps1

Get-Content .\install.ps1
.\install.ps1
```

**What the installer does**

- Installs the latest stable release by default (drafts and prereleases ignored); pin an exact version with `SKILL_VERSION=v6.0.0 bash install.sh` (Windows: `$env:SKILL_VERSION="v6.0.0"`) — a pinned version that does not exist is a hard error, never a silent fallback;
- Downloads the release's `SHA256SUMS` and verifies the ZIP's SHA-256 before extraction; a mismatch aborts immediately and never touches an existing installation (if the release has no `SHA256SUMS`, the script clearly reports structure-only checking);
- Rejects ZIPs with absolute paths, `../` traversal, or anything outside a single `thinking-engine/` root; verifies `SKILL.md` declares `name: thinking-engine` and that the package `VERSION` matches the release tag;
- Backs up an existing installation, replaces it only after all checks pass, removes the backup after verifying the new install, and restores the old version on failure;
- No sudo, no admin rights, no shell-config or system changes; only the `thinking-engine` directory itself is touched; the temp directory is always cleaned up.

Target directory priority: `SKILL_DIR` > `CODEX_HOME/skills` > default `~/.codex/skills` (the skill lands in the `thinking-engine/` subdirectory). The installer prints the installed version, target directory, whether a previous version was replaced, and whether a rollback occurred.

**Uninstall**

```bash
rm -rf ~/.codex/skills/thinking-engine
```

or remove the `thinking-engine` subdirectory inside your custom `SKILL_DIR` / `CODEX_HOME/skills`. **Do not delete the whole skills directory.**

**Manual install**

1. Download `thinking-engine-v6.0.0.zip` from [Releases](../../releases) (verify against the `SHA256SUMS` asset);
2. Unzip and confirm there is a single `thinking-engine` directory;
3. Import it following the current Codex Skills installation documentation for your environment;
4. Invoke with:

```
Use $thinking-engine to analyze this decision: identify the real question first, then give a clear conclusion, the strongest counter-argument, risk boundaries, and a next validation step.
```

## Validation

Four deterministic checks ship with the package (Python 3 + PyYAML):

```bash
python scripts/audit_skill.py                # structural audit
python scripts/semantic_reference_check.py   # semantic cross-reference validation
python scripts/regression_check.py           # routing and activation regression
python scripts/eval_suite_check.py           # behavioral evaluation suite check
```

All pass for v6.0.0 (see [`AUDIT_REPORT.md`](AUDIT_REPORT.md)). Note: the evaluation script validates suite structure and coverage — it is not a substitute for long-run empirical scoring of real model outputs.

## Known limitations

- The 24 global cards are curated operational perspectives, not an exhaustive history of world philosophy.
- Source inclusion establishes lineage and boundaries, not universal predictive validity.
- Behavioral cases need periodic execution against real model outputs.
- Routing remains a judgment task; controls reduce but cannot eliminate poor selection.
- Current domain evidence for medical, legal, financial, scientific, and technical questions must be obtained separately.

## License

The core files of this project are open-sourced under the [Mozilla Public License 2.0 (MPL-2.0)](LICENSE).

You may use, modify, and distribute them, including commercially. If you modify MPL-2.0-covered files and distribute them, you must make the modified files available under MPL-2.0.

The project name, logo, and official brand identity are not part of the trademark rights granted by the software license. Derivative projects must not present themselves as the official version or imply endorsement by the author or the official repository (see [`TRADEMARKS.md`](TRADEMARKS.md)).

Full terms: [`LICENSE`](LICENSE).

## Acknowledgements

Built on public intellectual traditions: system dynamics (Forrester, Meadows), judgment and decision research (Kahneman, Tversky, Tetlock), decision analysis (Raiffa), game theory (von Neumann), competitive strategy (Porter), Theory of Constraints (Goldratt), and the lineages recorded in [`references/source-map.md`](references/source-map.md), [`references/expert-sources.md`](references/expert-sources.md), and [`references/global-sources.md`](references/global-sources.md).

See [`SOURCE_AUDIT.md`](SOURCE_AUDIT.md) for how these sources are cited and the copyright review record, [`AUTHORS.md`](AUTHORS.md) for authorship, and [`CITATION.cff`](CITATION.cff) for citation metadata.
