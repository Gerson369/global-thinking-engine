# Forecast Scoring and Decision Architecture III

Version: 6.0.0

This file contains Expert Core cards E103–E108. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E103 — Proper forecast scoring and Brier review

**Catalog mapping:** M052  
**Source basis:** S94  
**Evidence status:** Mathematically defined proper scoring rule; interpretation depends on event structure and comparison baseline.

**Definition**  
Score probabilistic forecasts using squared error so honest probability reporting is rewarded across repeated resolved events.

**Use when**
- forecasting quality must be measured;
- teams hide uncertainty behind binary calls;
- calibration and resolution need improvement;
- models or forecasters are compared;

**Do not use as**
- a single universal score across incomparable events;
- evaluation without a base-rate benchmark;
- optimization that ignores decision value;

**Procedure**
1. Define binary events and resolution criteria.
2. Record forecast probability before outcome.
3. Compute squared probability error at resolution.
4. Aggregate by comparable domain and horizon.
5. Decompose or inspect calibration and resolution.
6. Compare with simple base-rate and prior-process benchmarks.

**Key questions**
- Did the score beat the base-rate forecast?
- Is poor performance from calibration or lack of discrimination?
- Are events comparable enough to aggregate?

**Common failure**  
Improving average score by making every forecast close to the base rate while losing useful resolution.

**Best combinations:** E100 calibration, E006 Bayesian updates, M054 leading indicators.  
**Tension with:** E009 expected value. A well-scored forecast still needs decision-specific utilities.

**Mini-example**  
Launch probabilities are scored quarterly, revealing strong discrimination but systematic overconfidence.

**Update signal**  
Change aggregation, benchmark or scoring rule when event classes and decision needs differ.

---

## E104 — Reversible and irreversible decision architecture

**Catalog mapping:** M060  
**Source basis:** S11, S95  
**Evidence status:** Decision-process heuristic grounded in option value; reversibility is a continuum, not a binary label.

**Definition**  
Match decision speed, evidence threshold and authority to the cost of reversal, learning value and time sensitivity.

**Use when**
- teams overanalyze small experiments;
- large commitments are made casually;
- a staged path can preserve options;
- decision latency threatens opportunity;

**Do not use as**
- calling a decision reversible when reputation or path dependence remains;
- using speed to bypass safety;
- delaying all one-way decisions indefinitely;

**Procedure**
1. List financial, legal, technical, human and reputational reversal costs.
2. Estimate how reversibility changes over time.
3. Identify a smaller two-way-door step.
4. Set evidence and review requirements proportional to irreversibility.
5. Assign authority near the information for reversible choices.
6. Define triggers before escalating commitment.

**Key questions**
- What cannot be recovered after this move?
- Can we buy information with a smaller commitment?
- When does this option become harder to reverse?

**Common failure**  
Treating software rollback as full reversibility while customer trust and data migration are not reversible.

**Best combinations:** M061 real options, E010 safety margin, E025 experiments.  
**Tension with:** E026 OODA. Move fast through reversible probes and slow down at irreversible thresholds.

**Mini-example**  
Pilot a new course format with one cohort before changing the brand promise and instructor model globally.

**Update signal**  
Reclassify when switching costs, regulation, stakeholder commitments or time pressure changes.

---

## E105 — Regret-aware decision checking

**Catalog mapping:** M063  
**Source basis:** S96  
**Evidence status:** Decision-theoretic and behavioral perspective; anticipated regret is informative but emotionally biased.

**Definition**  
Examine which future comparison with the forgone alternative would create meaningful regret, without replacing probability, utility and risk analysis.

**Use when**
- options have identity or life-path consequences;
- inaction and action create asymmetric learning;
- the user values avoiding a specific missed opportunity;
- expected values are close;

**Do not use as**
- choosing the most emotionally vivid story;
- ignoring ruin or ethical constraints;
- assuming future preferences equal current emotion;

**Procedure**
1. List plausible future states and forgone comparisons.
2. Separate regret of action, inaction and process failure.
3. Weight plausibility, reversibility and learning.
4. Run a future-self and outside-view check.
5. Identify a trial that reduces both uncertainty and irreversible regret.
6. Choose using values plus evidence, not regret alone.

**Key questions**
- What would I regret because it violated a value versus because the outcome was unlucky?
- Can a reversible test reduce this regret?
- Is the feared regret vivid but improbable?

**Common failure**  
Using “I might regret it” to justify any risky opportunity.

**Best combinations:** E008 opportunity cost, E104 reversibility, E007 outside view.  
**Tension with:** E009 expected value. Use regret as a value dimension, not as a replacement for probabilities.

**Mini-example**  
Before changing careers, run a bounded project or leave arrangement that creates evidence without permanent exit.

**Update signal**  
Revise as preferences, opportunity windows and trial evidence change.

---

## E106 — Satisficing under bounded rationality

**Catalog mapping:** M064  
**Source basis:** S97  
**Evidence status:** Core bounded-rationality model; the aspiration level must be explicit and revisable.

**Definition**  
Choose the first option that meets a defensible threshold when search, time and cognition are limited, rather than pretending exhaustive optimization is possible.

**Use when**
- decision cost exceeds likely gain from more search;
- feedback is fast and choice reversible;
- many options are similar;
- a crisis needs a minimum acceptable solution;

**Do not use as**
- settling for preventable low quality;
- using arbitrary thresholds;
- avoiding analysis for irreversible choices;

**Procedure**
1. Define non-negotiables and minimum acceptable performance.
2. Estimate search cost and decision deadline.
3. Order options by low-cost information.
4. Accept an option only when all thresholds are met.
5. Preserve monitoring and switching if reversible.
6. Review aspiration level after feedback.

**Key questions**
- What is good enough for this context?
- How much value could more search realistically add?
- Which criterion must not be compromised?

**Common failure**  
Calling the first convenient option “good enough” without a threshold.

**Best combinations:** E104 reversibility, E107 MCDA, M059 value of information.  
**Tension with:** E001 first principles. Novel high-leverage choices may justify deeper reconstruction before satisficing.

**Mini-example**  
Select a scheduling tool that meets security, integration and usability thresholds rather than comparing fifty marginal features.

**Update signal**  
Raise or lower thresholds when stakes, alternatives or switching cost changes.

---

## E107 — Multi-criteria decision analysis with weight sensitivity

**Catalog mapping:** M065  
**Source basis:** S98  
**Evidence status:** Formal decision-support method; explicit weights improve transparency but can create false precision.

**Definition**  
Compare options across distinct criteria, scales and stakeholder values, then test whether the ranking survives plausible changes in weights and scores.

**Use when**
- options trade off cost, quality, time and risk;
- stakeholders value different outcomes;
- the choice cannot be reduced to one metric;
- decision rationale must be auditable;

**Do not use as**
- manufacturing objectivity from arbitrary numbers;
- double-counting correlated criteria;
- compensating away hard ethical or safety constraints;

**Procedure**
1. Define options and eliminate those violating constraints.
2. Choose non-overlapping value-relevant criteria.
3. Create transparent scoring anchors.
4. Elicit weights through trade-off questions.
5. Calculate rankings and run sensitivity.
6. Discuss disagreements and noncompensatory constraints before deciding.

**Key questions**
- Are two criteria counting the same value?
- What trade-off does a weight imply?
- Which plausible weight change flips the winner?

**Common failure**  
Using precise decimals to conceal subjective judgments and weak data.

**Best combinations:** E024 sensitivity, E008 opportunity cost, E010 safety margin.  
**Tension with:** E106 satisficing. Use MCDA when trade-offs matter enough to justify the additional structure.

**Mini-example**  
A venue decision scores accessibility, cost, capacity, brand fit and cancellation risk, then tests weight changes.

**Update signal**  
Revise scores and weights when evidence, stakeholders or objectives change.

---

## E108 — Kelly growth-optimal allocation with ruin controls

**Catalog mapping:** M066  
**Source basis:** S99  
**Evidence status:** Mathematically rigorous for repeated bets with known distributions; extremely sensitive to estimation error and nonstationarity.

**Definition**  
Choose the fraction of capital that maximizes expected logarithmic growth across repeated independent or modeled opportunities while avoiding overbetting.

**Use when**
- probabilities and payoffs are quantified;
- the opportunity repeats;
- capital can be divided;
- long-run growth rather than single-period utility is relevant;

**Do not use as**
- one-off life decisions;
- uncertain edge with no robust estimate;
- uncapped leverage or correlated tail risk;
- money needed for survival;

**Procedure**
1. Estimate net payoff and probability distribution.
2. Verify positive edge and repeated opportunity.
3. Model dependence, drawdown and estimation error.
4. Calculate full Kelly as an upper benchmark.
5. Apply fractional Kelly and hard survival constraints.
6. Re-estimate as edge and market conditions change.

**Key questions**
- Is the edge real, repeatable and stationary?
- What happens if probability is wrong?
- Can drawdown force exit before long-run growth appears?

**Common failure**  
Using Kelly terminology to rationalize aggressive bets with guessed probabilities.

**Best combinations:** E009 expected value, E010 safety margin, E020 barbell and optionality.  
**Tension with:** M096 robust reasoning. Under deep uncertainty, robustness can dominate growth optimality.

**Mini-example**  
An investment strategy uses quarter-Kelly after accounting for correlation and model uncertainty, with capital outside the strategy protected.

**Update signal**  
Reduce or stop when calibration, liquidity, independence or edge deteriorates.

---
