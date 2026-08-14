# Causal Identification and Forecasting III

Version: 6.0.0

This file contains Expert Core cards E097–E102. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E097 — Causal DAG design and adjustment

**Catalog mapping:** M037  
**Source basis:** S06  
**Evidence status:** Formal causal-graph method; conclusions inherit the graph’s substantive assumptions.

**Definition**  
Use a directed acyclic graph to encode assumed causal relations, identify open biasing paths, and select observations or interventions that answer the target query.

**Use when**
- covariate adjustment is disputed;
- mediators, confounders and colliders are mixed;
- multiple causal questions use the same variables;
- selection bias is plausible;

**Do not use as**
- a data-driven correlation diagram;
- proof that the arrows are correct;
- automatic adjustment for every ancestor;

**Procedure**
1. Define exposure, outcome and estimand.
2. Draw arrows from domain assumptions before inspecting desired results.
3. Mark confounders, mediators, colliders and selection variables.
4. Use back-door or other criteria to identify adjustment.
5. Test implied independencies and alternative plausible graphs.
6. Report graph uncertainty and sensitivity.

**Key questions**
- Which path creates noncausal association?
- What variable would adjustment accidentally open?
- Is the goal total effect or direct effect?

**Common failure**  
Conditioning on a collider because it predicts the outcome.

**Best combinations:** E096 confounding, E095 counterfactuals, E012 falsification.  
**Tension with:** E080 MECE. DAG nodes can overlap conceptually; causal structure matters more than category neatness.

**Mini-example**  
A platform study avoids controlling for post-recommendation clicks when estimating total recommendation effect.

**Update signal**  
Change adjustment when domain evidence changes an arrow or selection process.

---

## E098 — Triangulation across methods and measures

**Catalog mapping:** M039  
**Source basis:** S91  
**Evidence status:** Established validation strategy; convergence is persuasive only when sources have meaningfully different biases.

**Definition**  
Combine evidence from distinct methods, data sources, measures or populations and ask whether their independent strengths compensate for one another’s weaknesses.

**Use when**
- no single design is decisive;
- measurement error is likely;
- qualitative and quantitative evidence can complement;
- causal claims need robustness across assumptions;

**Do not use as**
- counting sources as votes;
- combining studies with the same hidden bias;
- averaging incompatible constructs;

**Procedure**
1. Define the claim and major threats to validity.
2. Choose methods with different error structures.
3. Prestate what convergence and divergence would mean.
4. Compare effect direction, magnitude, mechanism and boundary.
5. Investigate disagreements rather than hiding them.
6. Update confidence based on independence and diagnosticity.

**Key questions**
- Do these methods fail in the same way?
- What does each observe that the others cannot?
- Which disagreement is informative?

**Common failure**  
Calling ten reposted articles independent confirmation.

**Best combinations:** E012 falsification, E099 natural experiment, E031 confirmation control.  
**Tension with:** E076 parsimony. Multiple evidence streams should reduce uncertainty, not create an incoherent pile.

**Mini-example**  
Customer interviews, usage logs and a randomized onboarding test converge on the same friction point.

**Update signal**  
Lower confidence when convergence comes from shared sampling, definitions or incentives.

---

## E099 — Natural-experiment identification

**Catalog mapping:** M040  
**Source basis:** S92  
**Evidence status:** Quasi-experimental design; credibility depends on as-if random variation and exclusion assumptions.

**Definition**  
Use externally generated variation, thresholds, timing or institutional rules that assign exposure independently enough to approximate a randomized comparison.

**Use when**
- randomization is infeasible or unethical;
- policy timing or eligibility creates comparison;
- a discontinuity, lottery or shock affects exposure;
- observational data contain a credible assignment mechanism;

**Do not use as**
- any event that happened naturally;
- a before-after comparison without control;
- ignoring manipulation, spillovers or concurrent shocks;

**Procedure**
1. Describe the assignment mechanism.
2. State why it is plausibly independent of potential outcomes.
3. Choose design: discontinuity, difference-in-differences, instrument or lottery.
4. Test balance, pre-trends, manipulation and placebo outcomes.
5. Assess exclusion, spillover and external-validity limits.
6. Estimate and report the local effect actually identified.

**Key questions**
- Why did otherwise comparable units receive different exposure?
- Could units manipulate assignment?
- What else changed at the same threshold or time?

**Common failure**  
Calling a regional rollout natural when regions were selected for expected success.

**Best combinations:** E095 counterfactuals, E097 DAG, E098 triangulation.  
**Tension with:** E007 outside view. A locally credible effect may not generalize to other populations.

**Mini-example**  
A waitlist lottery estimates the effect of course access among eligible applicants, not all potential learners.

**Update signal**  
Downgrade when assignment, exclusion, pre-trend or spillover assumptions fail.

---

## E100 — Forecast calibration and confidence tracking

**Catalog mapping:** M047  
**Source basis:** S10, S94  
**Evidence status:** Empirically testable forecasting discipline; reliable assessment requires repeated comparable predictions.

**Definition**  
Align stated probabilities with observed frequencies over time and distinguish calibration from discrimination, resolution and usefulness.

**Use when**
- teams make repeated forecasts;
- confidence language is vague;
- overconfidence or underconfidence is suspected;
- forecast process needs feedback;

**Do not use as**
- judging one prediction by outcome alone;
- forcing precise numbers without a reference class;
- equating calibration with high accuracy;

**Procedure**
1. Define resolvable events and deadlines.
2. Record probability before outcome.
3. Group comparable forecasts by probability bands.
4. Compare predicted and observed frequencies.
5. Inspect resolution and base-rate skill.
6. Adjust process, not individual probabilities after the fact.

**Key questions**
- When we say 70%, does it happen about seven times in ten?
- Are probabilities meaningfully separated from the base rate?
- Which question types are miscalibrated?

**Common failure**  
Calling a 70% forecast wrong because the 30% outcome occurred.

**Best combinations:** E103 Brier scoring, E006 Bayesian updating, E007 outside view.  
**Tension with:** M053 ranges. Use probabilities when events are resolvable; use ranges for continuous uncertain quantities.

**Mini-example**  
A content team logs launch forecasts and discovers that “high confidence” predictions resolve only 55% of the time.

**Update signal**  
Recalibrate by domain, horizon and forecaster as sufficient cases accumulate.

---

## E101 — Fermi decomposition and order-of-magnitude estimation

**Catalog mapping:** M048  
**Source basis:** S10, S111  
**Evidence status:** Approximation method; useful for bounding unknown quantities when direct data are unavailable.

**Definition**  
Break an unknown quantity into factors that can be roughly estimated, preserve units, and use ranges to expose the assumptions driving magnitude.

**Use when**
- a fast feasibility estimate is needed;
- direct data are unavailable or expensive;
- a claim’s magnitude should be sanity-checked;
- value of further research must be assessed;

**Do not use as**
- fake precision;
- substitute for available high-quality measurement;
- multiplying many unconstrained guesses;

**Procedure**
1. Define the target quantity and units.
2. Write a multiplicative or additive identity.
3. Estimate each factor using anchors and ranges.
4. Compute low, central and high orders of magnitude.
5. Identify the dominant uncertainty and cross-check independently.
6. Decide whether the estimate is sufficient for action or data collection.

**Key questions**
- What must be multiplied or added to produce this quantity?
- Which factor dominates uncertainty?
- Does an independent route produce the same magnitude?

**Common failure**  
Reporting 12,437 when the inputs are uncertain by a factor of three.

**Best combinations:** M053 intervals, E024 sensitivity, M059 value of information.  
**Tension with:** E100 calibration. Record estimates and outcomes to learn whether intuition is systematically biased.

**Mini-example**  
Estimate addressable workshop demand from population, eligibility, awareness, intent, capacity and price acceptance.

**Update signal**  
Replace rough factors as measured data arrive; keep the decomposition for auditability.

---

## E102 — Monte Carlo uncertainty propagation

**Catalog mapping:** M051  
**Source basis:** S93  
**Evidence status:** Formal simulation technique; output quality is limited by input distributions, dependence and model structure.

**Definition**  
Sample uncertain inputs repeatedly through a model to estimate the distribution of outcomes, tail probabilities and sensitivity of decisions.

**Use when**
- several uncertain variables interact;
- nonlinear formulas make analytic ranges difficult;
- tail risk or schedule risk matters;
- a point estimate hides outcome dispersion;

**Do not use as**
- repair for unsupported assumptions;
- automatic use of normal distributions;
- simulation without dependence or validation;

**Procedure**
1. Define the decision model and outputs.
2. Specify input distributions from data or transparent judgment.
3. Model dependence and constraints.
4. Run enough simulations for stable decision statistics.
5. Inspect quantiles, tail events and sensitivity.
6. Validate against historical or held-out outcomes.

**Key questions**
- Which inputs are uncertain and correlated?
- What tail probability changes the decision?
- Does the model reproduce known cases?

**Common failure**  
Running ten thousand samples of a structurally wrong model and mistaking volume for confidence.

**Best combinations:** E024 sensitivity, M053 ranges, E010 safety margin.  
**Tension with:** E106 satisficing. Use simulation only when it can materially change a consequential choice.

**Mini-example**  
A project schedule samples task durations and dependencies to estimate the probability of finishing by a launch date.

**Update signal**  
Revise distributions, dependence or structure when calibration and backtests fail.

---
