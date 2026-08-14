# Durability, Governance and Resilience III

Version: 6.0.0

This file contains Expert Core cards E109–E114. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E109 — Lindy durability heuristic

**Catalog mapping:** M072  
**Source basis:** S18  
**Evidence status:** Heuristic associated with non-perishable cultural and institutional phenomena; not a universal survival law.

**Definition**  
For entities without a natural biological shelf life, longer survival may indicate resilience and imply a longer remaining horizon, conditional on regime stability.

**Use when**
- comparing enduring ideas, practices or institutions;
- hype and novelty distort judgment;
- survival has repeatedly tested hidden failure modes;
- replacement pressure is observable;

**Do not use as**
- people, organisms or perishable assets;
- technologies facing discontinuous regime shifts;
- proof that old is better or true;

**Procedure**
1. Check that the object is non-perishable.
2. Define the relevant survival environment.
3. Identify selection tests already survived.
4. Assess regime change and substitution risk.
5. Use age as one prior among evidence.
6. Update with present fitness and fragility.

**Key questions**
- Has survival actually exposed it to meaningful tests?
- Is the environment comparable to the past?
- What discontinuity could invalidate the age signal?

**Common failure**  
Assuming a long-lived business model remains durable after distribution technology changes.

**Best combinations:** E007 outside view, E018 path dependence, E041 dynamic capabilities.  
**Tension with:** E055 disruption. Durability is a prior, while structural change can sharply reduce it.

**Mini-example**  
A centuries-old teaching practice earns a durability prior, but evidence of learning outcomes still matters.

**Update signal**  
Discount Lindy when regime, substrate or replacement economics changes.

---

## E110 — Commons governance and collective-action design

**Catalog mapping:** M086  
**Source basis:** S100, S101  
**Evidence status:** Established institutional research; commons outcomes depend on governance, boundaries and local conditions.

**Definition**  
Analyze how individually rational use can degrade a shared resource and design rules, monitoring and legitimacy that sustain collective provision or restraint.

**Use when**
- many actors draw from a shared pool;
- benefits are private while costs are distributed;
- free riding or overuse appears;
- central control and privatization are not the only options;

**Do not use as**
- claim that all commons inevitably collapse;
- one universal governance template;
- ignoring power, exclusion or ecological limits;

**Procedure**
1. Define the resource, users and boundaries.
2. Map appropriation, contribution and externalities.
3. Assess monitoring, trust, conflict resolution and rule legitimacy.
4. Compare state, market, community and polycentric arrangements.
5. Design graduated sanctions and adaptive rules.
6. Track resource condition and distributional outcomes.

**Key questions**
- Who can use the resource and who bears depletion?
- Can users observe and enforce rules cheaply?
- Are rules locally legitimate and adaptable?

**Common failure**  
Imposing a distant rule that users cannot monitor or regard as fair.

**Best combinations:** E046 mechanism design, E044 repeated cooperation, E017 incentives.  
**Tension with:** E049 transaction-cost governance. Select governance by local information, scale and enforcement costs.

**Mini-example**  
A shared expert-support pool sets access rules, contribution expectations, usage visibility and graduated limits.

**Update signal**  
Revise when group size, mobility, monitoring cost or resource regeneration changes.

---

## E111 — Swiss-cheese barrier architecture

**Catalog mapping:** M091  
**Source basis:** S102  
**Evidence status:** Influential safety model; barriers may share dependencies and should not be assumed independent.

**Definition**  
Prevent a single active error from becoming harm by combining imperfect layers that detect, block, recover or limit consequences while addressing latent conditions.

**Use when**
- safety depends on one control;
- human error cannot be eliminated;
- failures pass through several process stages;
- incident review overfocuses on the last actor;

**Do not use as**
- adding redundant paperwork without control value;
- assuming layers are independent;
- using the metaphor instead of testing defenses;

**Procedure**
1. Define the hazard and loss event.
2. Map prevention, detection, response and recovery barriers.
3. Identify holes, bypasses and common-cause dependencies.
4. Assign ownership and test frequency.
5. Strengthen high-value latent conditions, not only frontline behavior.
6. Exercise barrier failure combinations and recovery.

**Key questions**
- Which single failure can defeat several layers?
- How is each barrier tested?
- What latent condition enlarges many holes at once?

**Common failure**  
Counting multiple approvals as independent defenses when all rely on the same bad data.

**Best combinations:** E065 FMEA, E113 defense in depth, E021 premortem.  
**Tension with:** E063 lean flow. Remove waste but preserve controls that materially interrupt hazard paths.

**Mini-example**  
Payment release uses role separation, anomaly detection, amount limits, confirmation and recovery procedures.

**Update signal**  
Redesign after incidents, near misses, bypass discovery or dependency change.

---

## E112 — Risk-matrix use with ordinal caution

**Catalog mapping:** M094  
**Source basis:** S103  
**Evidence status:** Common risk-assessment technique; ordinal likelihood-impact products can mis-rank risks and conceal uncertainty.

**Definition**  
Use a likelihood–consequence grid as a screening and communication tool, with explicit scales, exposure context and escalation outside the matrix.

**Use when**
- many risks need initial triage;
- teams need shared severity language;
- quantitative data are limited;
- ownership and review cadence must be assigned;

**Do not use as**
- precise ranking from color boxes;
- comparison of catastrophic tail risks using averages;
- multiplying arbitrary ordinal numbers as cardinal values;

**Procedure**
1. Define consequence dimensions and time horizon.
2. Anchor likelihood and impact categories with examples.
3. Assess inherent and residual risk separately.
4. Record uncertainty, velocity and detectability.
5. Escalate catastrophic or fat-tail risks outside matrix ranking.
6. Assign controls, owner and review trigger.

**Key questions**
- What does “likely” mean numerically or behaviorally?
- Could low-frequency severity dominate?
- How confident is the category assignment?

**Common failure**  
Treating two “medium” risks as equivalent despite different uncertainty and tail structure.

**Best combinations:** E065 FMEA, E020 fat-tail and bounded optionality, E010 safety margin.  
**Tension with:** E009 expected value. Use quantitative analysis when reliable probabilities and consequences exist.

**Mini-example**  
A project matrix screens routine risks, while data loss and legal exposure receive separate scenario analysis.

**Update signal**  
Reassess when exposure, controls, evidence or consequence thresholds change.

---

## E113 — Defense-in-depth control design

**Catalog mapping:** M095  
**Source basis:** S104, S102  
**Evidence status:** Established safety and security practice; additional layers can add complexity and common-mode failure.

**Definition**  
Combine preventive, detective, responsive and recovery controls across independent mechanisms so no single failure determines the outcome.

**Use when**
- the asset is critical;
- threats or errors bypass single controls;
- recovery matters as much as prevention;
- control failure may be correlated;

**Do not use as**
- maximizing number of controls;
- duplicate layers with the same dependency;
- substitute for secure architecture or hazard removal;

**Procedure**
1. Define assets, threats, hazards and unacceptable losses.
2. Place controls across prevention, detection, containment and recovery.
3. Analyze independence, common dependencies and bypass paths.
4. Prioritize controls that reduce attack or failure surface.
5. Test layers individually and in combination.
6. Maintain observability, ownership and recovery drills.

**Key questions**
- What happens when the strongest control fails?
- Which layers depend on the same identity, vendor or data?
- Can the system recover within tolerance?

**Common failure**  
Adding alerts that all feed an unstaffed response channel.

**Best combinations:** E111 Swiss cheese, E065 FMEA, M096 robust reasoning.  
**Tension with:** E114 standardize vs automate. Automation can strengthen consistency but create shared-mode risk.

**Mini-example**  
Critical content deletion requires permissions, confirmation, immutable backup, anomaly alert and tested restore.

**Update signal**  
Revise after threat changes, control drift, dependency consolidation or recovery tests.

---

## E114 — Standardize-before-automation judgment

**Catalog mapping:** M106  
**Source basis:** S72, S105  
**Evidence status:** Operations and human-factors principle; some variable expert work should not be standardized prematurely.

**Definition**  
Clarify purpose, reduce unnecessary variation and stabilize a process before automating it, while preserving human competence and exception handling.

**Use when**
- automation is proposed for a broken process;
- exceptions dominate the workflow;
- quality varies because steps are unclear;
- human monitoring will remain necessary;

**Do not use as**
- standardizing exploratory or relational work into rigidity;
- removing human judgment from high-uncertainty cases;
- assuming automation eliminates work;

**Procedure**
1. Define customer outcome and failure modes.
2. Observe actual work, including workarounds and exceptions.
3. Remove waste and clarify decision rules.
4. Standardize stable components with feedback.
5. Automate only where inputs, outputs and exceptions are controlled.
6. Design human oversight, skill retention and fallback.

**Key questions**
- Are we automating value or merely existing friction?
- What exception requires expert judgment?
- Can people still intervene effectively after automation?

**Common failure**  
Automating bad data entry and scaling error faster.

**Best combinations:** E063 lean flow, E030 cognitive load, E113 defense in depth.  
**Tension with:** E054 exploration. Keep discovery work flexible while standardizing proven delivery components.

**Mini-example**  
Before automating customer triage, define issue taxonomy, escalation rules, quality checks and fallback ownership.

**Update signal**  
Change automation boundaries when exception rate, model drift or human skill decay changes.

---
