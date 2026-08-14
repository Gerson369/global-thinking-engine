# Complexity and Causal Reasoning III

Version: 6.0.0

This file contains Expert Core cards E091–E096. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E091 — Cynefin context diagnosis

**Catalog mapping:** M031  
**Source basis:** S36  
**Evidence status:** Official sense-making framework; categories guide action style and are not labels for people or industries.

**Definition**  
Classify the current situation as clear, complicated, complex, chaotic or confused so the decision method matches the relationship between cause, effect and adaptation.

**Use when**
- teams apply best practice to novel situations;
- expert analysis and experimentation are being confused;
- a crisis requires stabilization;
- a mixed problem needs decomposition;

**Do not use as**
- a permanent classification;
- a substitute for domain evidence;
- a complexity label used to avoid accountability;

**Procedure**
1. Identify the decision unit rather than classify the whole organization.
2. Assess whether cause-effect is known, discoverable, retrospective or currently absent.
3. Separate mixed subproblems.
4. Choose sense–categorize–respond, sense–analyze–respond, probe–sense–respond, or act–sense–respond.
5. Use constraints appropriate to the domain.
6. Reclassify as knowledge and stability change.

**Key questions**
- Can experts analyze this reliably before acting?
- Will agents adapt to the intervention?
- Is immediate stabilization required?

**Common failure**  
Calling any difficult problem complex and skipping analysis that could resolve it.

**Best combinations:** E092 complex adaptive systems, E025 safe experiments, E026 OODA.  
**Tension with:** E080 MECE. Decompose confused problems, but preserve interactions in genuinely complex domains.

**Mini-example**  
Payroll calculation is clear, tax structuring is complicated, a new community product is complex, and an active data breach is chaotic.

**Update signal**  
Move domains when causal knowledge, constraints or stability changes.

---

## E092 — Complex-adaptive-system intervention

**Catalog mapping:** M032  
**Source basis:** S35, S36  
**Evidence status:** Complexity-science framework; precise prediction is often limited because agents learn and co-adapt.

**Definition**  
Treat outcomes as emerging from diverse adaptive agents, local rules, feedback and environmental change; favor portfolios of bounded probes and continuous sensing.

**Use when**
- participants change behavior in response to policy;
- network interactions dominate averages;
- history and local context matter;
- small interventions may produce heterogeneous outcomes;

**Do not use as**
- claim that nothing can be known;
- random experimentation without safety constraints;
- use of “emergence” to avoid specifying observations;

**Procedure**
1. Map agents, local rules, resources and interaction networks.
2. Identify attractors, constraints and feedback rather than one forecast.
3. Design diverse safe-to-fail probes.
4. Define amplification and dampening signals.
5. Observe patterns at multiple scales.
6. Scale what works locally while preserving adaptation.

**Key questions**
- Who adapts after the intervention?
- Which local interactions create the pattern?
- What can be safely probed rather than predicted?

**Common failure**  
Rolling out one optimized solution based on average behavior in a heterogeneous adaptive system.

**Best combinations:** E036 emergence, E091 Cynefin, E025 experimentation.  
**Tension with:** E066 standard improvement. Standardize stable components while probing adaptive ones.

**Mini-example**  
A community engagement program tests several facilitation and incentive patterns across cohorts instead of assuming one universal design.

**Update signal**  
Revise when interaction topology, agent rules or attractor patterns shift.

---

## E093 — Correlation–causation separation

**Catalog mapping:** M033  
**Source basis:** S06  
**Evidence status:** Foundational causal-inference principle; association is evidence only under explicit assumptions or designs.

**Definition**  
Ask whether the observed relationship would change under intervention, rather than assuming that co-movement, prediction or sequence establishes cause.

**Use when**
- a recommendation relies on observational association;
- a before-after chart is presented as proof;
- a predictive feature is treated as a lever;
- selection into treatment is plausible;

**Do not use as**
- dismissal of all observational evidence;
- proof that no causal effect exists;
- a demand for randomized trials in every domain;

**Procedure**
1. State the causal question as an intervention.
2. Describe the observed association and population.
3. List reverse causation, confounding, selection and measurement alternatives.
4. Identify a design or adjustment strategy.
5. Check temporal order and mechanism.
6. Express the conclusion at the strength justified by assumptions.

**Key questions**
- What would happen if we changed X while holding the causal structure?
- Why did units receive different X values?
- Could prediction remain strong while intervention fails?

**Common failure**  
Turning “users who do X succeed more” into “making users do X will cause success.”

**Best combinations:** E094–E097 causal mechanism, counterfactual, confounding and DAG.  
**Tension with:** E099 natural experiments. Strong quasi-experimental design can support causality without randomization.

**Mini-example**  
High course engagement predicts completion, but prior motivation may cause both; test encouragement or exploit credible variation.

**Update signal**  
Upgrade or downgrade when design assumptions, balance, mechanism or intervention evidence changes.

---

## E094 — Causal-mechanism chain testing

**Catalog mapping:** M034  
**Source basis:** S06, S86  
**Evidence status:** Causal reasoning tool; a plausible mechanism raises coherence but does not replace identification evidence.

**Definition**  
Specify the entities, actions and intermediate states through which a proposed cause would produce the outcome, with observable implications at each link.

**Use when**
- a causal claim is vague or magical;
- intermediate indicators can be measured;
- a failed intervention needs localization;
- multiple mechanisms imply different actions;

**Do not use as**
- storytelling after the fact;
- assuming biological or behavioral plausibility proves effect;
- adding unobservable mediators to protect a claim;

**Procedure**
1. Define cause, outcome, population and time.
2. Write the ordered mechanism steps.
3. Name necessary conditions and moderators.
4. Attach observable implications to each link.
5. Seek broken-link and alternative-mechanism evidence.
6. Revise the intervention to target the supported link.

**Key questions**
- What happens between X and Y?
- Which intermediate change should appear first?
- Where can the chain break?

**Common failure**  
Using jargon such as “engagement” as an unexplained causal step.

**Best combinations:** E088 delays, M054 leading indicators, E097 DAG.  
**Tension with:** E076 Occam. Prefer a parsimonious mechanism, but do not omit required steps.

**Mini-example**  
A reminder improves attendance only if noticed, interpreted, scheduled and not blocked by transport; each link is testable.

**Update signal**  
Revise when intermediates fail to move or move without the final outcome.

---

## E095 — Counterfactual outcome reasoning

**Catalog mapping:** M035  
**Source basis:** S06  
**Evidence status:** Core causal-inference concept; the same unit’s untreated outcome is unobservable and must be estimated under assumptions.

**Definition**  
Frame causal effect as the difference between the observed outcome and the outcome that would have occurred for the same case under an alternative action.

**Use when**
- credit or blame is assigned after an outcome;
- before-after comparisons ignore trends;
- a policy impact needs a comparison group;
- decision quality is judged solely by result;

**Do not use as**
- inventing an alternate history with certainty;
- equating a similar case with the true counterfactual;
- ignoring interference between units;

**Procedure**
1. Define treatment, alternative and outcome horizon.
2. Specify the target population or case.
3. Identify a credible counterfactual source: randomization, matching, trend, discontinuity or model.
4. State exchangeability and interference assumptions.
5. Test pre-treatment comparability and placebo outcomes.
6. Report effect uncertainty and assumption sensitivity.

**Key questions**
- Compared with what would otherwise have happened?
- Why is this comparison credible?
- Could treatment of one unit affect another?

**Common failure**  
Calling improvement after a program its impact when the outcome was already trending upward.

**Best combinations:** E093 correlation control, E096 confounding, E099 natural experiment.  
**Tension with:** E101 Fermi estimation. Rough counterfactuals may guide low-stakes action but must be labeled speculative.

**Mini-example**  
Renewal rose after a campaign; compare with eligible nonexposed cohorts and pre-period trends rather than the prior month alone.

**Update signal**  
Change the effect estimate when comparison validity, spillovers or trend assumptions fail.

---

## E096 — Confounder and common-cause control

**Catalog mapping:** M036  
**Source basis:** S06  
**Evidence status:** Core causal-inference procedure; unmeasured confounding can remain after statistical adjustment.

**Definition**  
Identify variables that influence both exposure and outcome, then decide whether design, measurement or adjustment can block the resulting noncausal path.

**Use when**
- treatment is self-selected;
- risk, motivation or resources affect both action and outcome;
- adjusted and unadjusted estimates differ;
- a causal graph includes common causes;

**Do not use as**
- controlling every available variable;
- adjusting for mediators or colliders;
- claiming all confounding is removed because a regression was run;

**Procedure**
1. State the causal effect of interest.
2. List pre-exposure common causes using domain knowledge.
3. Represent relationships in a DAG.
4. Choose a sufficient adjustment set without mediators or colliders.
5. Assess measurement quality and residual confounding.
6. Run sensitivity or negative-control checks.

**Key questions**
- What caused both X and Y before X occurred?
- Are we conditioning on a consequence of treatment?
- How strong would an unmeasured confounder need to be?

**Common failure**  
Adding post-treatment engagement to a model and blocking part of the effect being estimated.

**Best combinations:** E097 DAG, E024 sensitivity, E098 triangulation.  
**Tension with:** E076 parsimony. A minimal sufficient adjustment set is better than indiscriminate complexity.

**Mini-example**  
Higher coaching use correlates with success; baseline motivation and available time may confound the estimate.

**Update signal**  
Revise when a new common cause, measurement bias or sensitivity result is found.

---
