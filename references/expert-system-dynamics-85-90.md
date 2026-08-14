# System Dynamics Completion III

Version: 6.0.0

This file contains Expert Core cards E085–E090. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E085 — Stocks, flows and accumulation dynamics

**Catalog mapping:** M022  
**Source basis:** S02, S04  
**Evidence status:** Core system-dynamics structure with mathematical grounding; units and boundaries must be consistent.

**Definition**  
Model what accumulates over time, the rates that increase or decrease it, and the delays separating flow changes from visible stock outcomes.

**Use when**
- levels change slowly despite strong action;
- backlogs, cash, trust, capability or inventory accumulate;
- people confuse totals with rates;
- a policy affects inflow and outflow differently;

**Do not use as**
- a metaphor without units;
- assuming every important variable is directly measurable;
- ignoring quality differences inside a stock;

**Procedure**
1. Define the stock and its unit.
2. Identify inflows and outflows with units per time.
3. Set the system boundary and initial condition.
4. Trace how decisions alter rates.
5. Estimate delays before stock movement is visible.
6. Monitor both level and rate to avoid false conclusions.

**Key questions**
- What is accumulating?
- Which rate actually changes the level?
- Could the stock worsen while the flow improves?

**Common failure**  
Celebrating lower inflow while a large backlog continues to grow because outflow is even lower.

**Best combinations:** E086–E088 feedback and delays, E061 Little’s Law.  
**Tension with:** E019 compounding. Compounding is one special accumulation pattern, not every stock-flow system.

**Mini-example**  
Customer trust is a stock affected by repeated delivery experiences; one campaign changes the inflow only slightly.

**Update signal**  
Revise when units do not balance, hidden flows appear or the boundary excludes major leakage.

---

## E086 — Reinforcing-feedback loop analysis

**Catalog mapping:** M023  
**Source basis:** S02, S04  
**Evidence status:** Core system-dynamics model; loop polarity must be traced through an even or odd number of negative links.

**Definition**  
Identify circular causation that amplifies growth or decline, and locate the resources, limits or balancing forces that eventually constrain it.

**Use when**
- growth or collapse accelerates;
- reputation, learning, network or panic feeds itself;
- small initial differences widen over time;
- a flywheel claim needs mechanism;

**Do not use as**
- assuming exponential growth continues indefinitely;
- calling any positive trend a feedback loop;
- ignoring delays and limiting conditions;

**Procedure**
1. Name the focal variable and direction of change.
2. Trace each causal link around the loop.
3. Verify that the loop returns with reinforcing polarity.
4. Identify delays and evidence for each link.
5. Find limiting resources or counterloops.
6. Choose an intervention that strengthens a beneficial loop or interrupts a harmful one.

**Key questions**
- How does more of A eventually create still more A?
- Which link is weakest or delayed?
- What limit will stop amplification?

**Common failure**  
Drawing circular arrows without specifying causal direction or measurable links.

**Best combinations:** E085 stocks and flows, E087 balancing feedback, E035 tipping points.  
**Tension with:** E010 safety margin. Reinforcing upside should not justify exposure to reinforcing downside or ruin.

**Mini-example**  
Better learner outcomes create testimonials, which improve fit of new enrollments, which further improves outcomes—until coaching capacity binds.

**Update signal**  
Revise when a presumed link weakens, saturation appears or a balancing loop takes over.

---

## E087 — Balancing-feedback and control analysis

**Catalog mapping:** M024  
**Source basis:** S02, S04  
**Evidence status:** Core control and system-dynamics structure; delays and measurement error can create oscillation or instability.

**Definition**  
Map how a system senses a gap from a target and acts to reduce it, including capacity limits, delays, noise and unintended controller behavior.

**Use when**
- performance returns toward a target;
- policies repeatedly correct overshoot;
- capacity or homeostasis limits growth;
- a KPI triggers automatic intervention;

**Do not use as**
- assuming the stated target is the actual system goal;
- ignoring controller incentives;
- treating every slowdown as resistance;

**Procedure**
1. Define the target, observed state and gap.
2. Identify the sensing mechanism and measurement delay.
3. Map the corrective action and its strength.
4. Check capacity, noise and actuator limits.
5. Simulate overshoot, oscillation and side effects.
6. Tune cadence, threshold or response strength.

**Key questions**
- What target is the system really regulating?
- How late is the signal?
- Can corrective action overshoot or create gaming?

**Common failure**  
Increasing corrective force when the real problem is delayed feedback.

**Best combinations:** E088 time delays, E050 metric gaming, M105 feedback cadence.  
**Tension with:** E086 reinforcing loops. Growth initiatives often activate balancing capacity or demand limits.

**Mini-example**  
Aggressive hiring responds to backlog, but training delay causes overcapacity just as demand normalizes.

**Update signal**  
Retune when delay, target, response capacity or noise changes.

---

## E088 — Delay-aware decision timing

**Catalog mapping:** M025  
**Source basis:** S02, S04  
**Evidence status:** System-dynamics principle; delay estimates are uncertain but ignoring them reliably creates overreaction.

**Definition**  
Separate action time, implementation time, observation time and outcome time so decisions are not reversed before their effects can be seen.

**Use when**
- policy effects arrive slowly;
- teams oscillate between initiatives;
- leading and lagging indicators conflict;
- inventory, health, learning or culture changes over time;

**Do not use as**
- waiting passively without leading indicators;
- claiming every failure only needs more time;
- using delay to avoid stop rules;

**Procedure**
1. Map the action-to-effect chain.
2. Estimate each implementation and measurement delay as a range.
3. Choose leading indicators for mechanism activation.
4. Set a no-panic window and scheduled review date.
5. Define early harm signals that override waiting.
6. Update the delay model after observed cycles.

**Key questions**
- When should the first credible signal appear?
- What would count as mechanism activation versus final outcome?
- What harm requires action before the lag resolves?

**Common failure**  
Changing strategy weekly when the causal effect requires a month, or waiting a month despite immediate safety signals.

**Best combinations:** M054 leading indicators, E066 PDSA, E024 sensitivity.  
**Tension with:** E026 OODA. Cycle quickly on observations and implementation, not necessarily on the final strategy.

**Mini-example**  
A content-format test is reviewed after enough impressions and retention data, not after the first hour of views.

**Update signal**  
Revise cadence when empirical lag distributions or process architecture changes.

---

## E089 — System-archetype hypothesis testing

**Catalog mapping:** M027  
**Source basis:** S89, S02  
**Evidence status:** Practice-oriented systems patterns; archetypes are prompts for diagnosis, not universal laws.

**Definition**  
Compare recurring behavior with known structures such as limits to growth, fixes that fail, shifting the burden, success to the successful and escalation.

**Use when**
- the same pattern recurs across contexts;
- quick fixes worsen long-term capability;
- growth repeatedly stalls at a moving limit;
- resources reinforce early winners;

**Do not use as**
- labeling a system after superficial resemblance;
- skipping direct causal mapping;
- assuming one archetype explains the whole system;

**Procedure**
1. Describe the behavior-over-time pattern.
2. Generate two or more candidate archetypes.
3. Map the actual feedback links and delays.
4. Identify evidence that would distinguish the patterns.
5. Locate leverage suggested by the best-supported structure.
6. Monitor whether intervention changes the predicted behavior.

**Key questions**
- Which recurring structure best explains the time pattern?
- What balancing loop or dependency is hidden?
- What prediction differs across candidate archetypes?

**Common failure**  
Naming “limits to growth” without identifying the limiting loop.

**Best combinations:** E002 systems, E086–E088 dynamics, E014 leverage points.  
**Tension with:** E076 parsimony. Prefer the simplest archetype that fits, but allow interacting structures.

**Mini-example**  
More marketing initially grows enrollment, then coaching quality falls and referrals decline: a limits-to-growth structure.

**Update signal**  
Switch archetypes when the predicted response to intervention fails.

---

## E090 — Unintended-consequence pathway analysis

**Catalog mapping:** M030  
**Source basis:** S90, S02  
**Evidence status:** Social-science and systems principle; identifying pathways does not determine their probability.

**Definition**  
Trace how an intervention changes incentives, information, adaptation, displacement and system feedback beyond its intended local effect.

**Use when**
- policy or KPI changes behavior;
- an intervention affects many stakeholders;
- local optimization may shift cost elsewhere;
- long delays hide secondary effects;

**Do not use as**
- a reason to reject all intervention;
- an unbounded list of imaginable harms;
- equating unintended with unforeseeable;

**Procedure**
1. State the intended mechanism and target.
2. Map affected actors, resources and constraints.
3. Trace likely adaptation, substitution and displacement.
4. Check feedback, delay and distributional effects.
5. Rank pathways by plausibility and severity.
6. Add guardrails, monitoring and revision triggers.

**Key questions**
- What becomes newly rewarding or costly?
- Where could the problem move rather than disappear?
- Who is outside the local objective?

**Common failure**  
Using one scary possibility to veto action without comparing likelihood or the consequences of inaction.

**Best combinations:** E003 second-order, E017 incentives, E050 Goodhart.  
**Tension with:** E106 satisficing. Do enough consequence analysis for the stakes, then act with monitoring.

**Mini-example**  
A response-time target improves average speed but causes agents to close difficult tickets prematurely; add quality and reopen guardrails.

**Update signal**  
Revise when actors adapt, costs relocate or new feedback appears.

---
