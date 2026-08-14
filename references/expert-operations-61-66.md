# Operations, Flow and Reliability II

Version: 6.0.0

This file contains Expert Core cards E061–E066. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E061 — Little’s Law and flow balance

**Catalog mapping:** M022, M103  
**Source basis:** S70  
**Evidence status:** Mathematical relationship for stable systems under appropriate averaging conditions.

**Definition**  
Relate average work in process, throughput rate and flow time: inventory equals throughput multiplied by average time in system.

**Use when**
- work accumulates and lead time is unclear;
- teams want to shorten delivery time;
- capacity, WIP and throughput are being confused;
- an operational flow is approximately stable over the observation window;

**Do not use as**
- a causal claim by itself;
- application to a rapidly changing or ill-defined boundary without care;
- an assumption that reducing WIP always preserves throughput;

**Procedure**
1. Define system boundary, item and observation period.
2. Measure average WIP, completion rate and flow time consistently.
3. Check approximate stability and conservation.
4. Use the relationship to detect inconsistent data or target combinations.
5. Reduce WIP, increase throughput or redesign flow based on the real constraint.
6. Monitor quality and blocking after intervention.

**Key questions**
- What exactly counts as an item entering and leaving?
- Are WIP, rate and time measured over the same boundary?
- Which variable can change without harming quality?

**Common failure**  
Demanding half the lead time while holding WIP and throughput assumptions unchanged.

**Best combinations:** E062 queueing, E063 lean flow, E013 bottleneck.  
**Tension with:** E054 exploration, where uncertain work may not form a stable repeatable flow.

**Mini-example**  
If a content team averages 30 pieces in progress and completes 10 per week, average flow time is about three weeks; shortening it requires lower WIP or higher sustained throughput.

**Update signal**  
Recalculate when product mix, boundary, arrival rate or capacity regime changes.

---

## E062 — Queueing, variability and utilization

**Catalog mapping:** M018, M025, M103  
**Source basis:** S71  
**Evidence status:** Formal queueing theory; exact predictions require distributional assumptions, but qualitative effects are robust.

**Definition**  
Recognize that waiting grows nonlinearly as utilization approaches capacity and that variability in arrivals or service amplifies delay.

**Use when**
- a highly utilized team has long unpredictable waits;
- small demand spikes create large backlogs;
- service levels deteriorate despite high productivity;
- capacity buffers or appointment rules are being debated;

**Do not use as**
- the belief that 100% utilization is efficient for variable work;
- using a simple queue formula without checking assumptions;
- ignoring priority classes, abandonment or batching;

**Procedure**
1. Measure arrival rate, service rate, variability and utilization.
2. Locate queues and distinguish active work from waiting.
3. Estimate how close the constraint is to saturation.
4. Reduce variability, batch size or arrival bursts where possible.
5. Add capacity or reserve slack at the true constraint.
6. Use priority rules carefully and monitor displaced work.

**Key questions**
- How variable are arrivals and service times?
- Which resource operates near saturation?
- What cost is hidden in waiting and expediting?

**Common failure**  
Planning every specialist at full utilization, then blaming individuals when urgent work causes cascading delay.

**Best combinations:** E061 Little’s Law, E013 bottleneck, E010 safety margin.  
**Tension with:** E019 compounding when spare capacity appears wasteful in the short run but protects long-term reliability.

**Mini-example**  
A coach calendar booked at 98% capacity cannot absorb reschedules or complex cases; modest protected slack may sharply reduce learner wait time.

**Update signal**  
Update with observed variability, abandonment, priority changes and service-time distributions.

---

## E063 — Lean flow, pull and WIP limits

**Catalog mapping:** M018, M019, M103  
**Source basis:** S72  
**Evidence status:** Mature operations philosophy with broad evidence in production and knowledge work; local adaptation is essential.

**Definition**  
Improve end-to-end value flow by exposing waste, limiting work in process, pulling from downstream demand and solving causes of interruption.

**Use when**
- too much work starts and too little finishes;
- handoffs, rework or waiting dominate lead time;
- priorities change faster than work completes;
- inventory hides quality or coordination problems;

**Do not use as**
- a headcount-cutting slogan;
- removing all buffers without understanding variability;
- copying factory rituals into knowledge work without adaptation;

**Procedure**
1. Define value from the customer perspective.
2. Map the end-to-end flow and waiting states.
3. Visualize work and impose WIP limits.
4. Use pull based on downstream capacity.
5. Stop and solve recurring defects or blockers.
6. Measure flow time, throughput, quality and burden together.

**Key questions**
- Where is work waiting rather than transforming?
- What problem is excess inventory hiding?
- Which WIP limit changes behavior at the system constraint?

**Common failure**  
Launching ten “priority” projects and using overtime to compensate for overloaded flow.

**Best combinations:** E061 Little’s Law, E062 queueing, E066 PDSA.  
**Tension with:** E059 stage-gate if governance batches decisions and creates long queues.

**Mini-example**  
A design team limits active campaigns, creates explicit ready criteria and pulls new work only when review capacity opens, reducing context switching and rework.

**Update signal**  
Adjust limits and policies when demand mix, constraint location or quality changes.

---

## E064 — Critical-path scheduling

**Catalog mapping:** M104  
**Source basis:** S73  
**Evidence status:** Formal project-network method; deterministic durations can understate uncertainty and resource contention.

**Definition**  
Identify the longest dependency path that determines the earliest possible completion and focus schedule protection on its tasks and interfaces.

**Use when**
- a project has dependent tasks and a hard date;
- many activities appear urgent;
- leaders need to know which delay moves the finish date;
- scope or sequencing alternatives are being compared;

**Do not use as**
- assuming all duration estimates are certain;
- ignoring shared-resource constraints;
- micromanaging noncritical work while interfaces fail;

**Procedure**
1. List deliverables, tasks and dependency relationships.
2. Estimate durations as ranges where uncertainty matters.
3. Build the network and calculate earliest/latest times.
4. Identify critical and near-critical paths.
5. Protect interfaces, scarce resources and schedule buffers.
6. Recalculate after scope, duration or resource changes.

**Key questions**
- Which chain, not which task, controls completion?
- How much float exists before a task becomes critical?
- Which resource conflict creates a different effective path?

**Common failure**  
Treating the initial critical path as permanent while changes create a new one.

**Best combinations:** E023 scenarios, E024 sensitivity, E062 queueing.  
**Tension with:** E025 experiments when discovery work cannot be reliably scheduled as fixed tasks.

**Mini-example**  
A course launch date is controlled by curriculum approval, recording, platform integration and QA—not by the number of parallel marketing tasks.

**Update signal**  
Recompute at every material change in scope, dependency, duration or resource availability.

---

## E065 — FMEA and failure-control prioritization

**Catalog mapping:** M090  
**Source basis:** S74  
**Evidence status:** Established reliability method; scoring is ordinal and depends on knowledgeable cross-functional judgment.

**Definition**  
Systematically identify failure modes, effects, causes, current controls and priorities for prevention or detection before harm occurs.

**Use when**
- a process or product has safety, quality or reliability risk;
- failures can be decomposed by step or component;
- controls must be prioritized before launch;
- near misses show repeated weak points;

**Do not use as**
- treating risk-priority numbers as precise probabilities;
- ranking without taking action;
- assuming independent failure modes when common causes exist;

**Procedure**
1. Define scope, functions and process steps.
2. List failure modes and effects at each step.
3. Identify causes and existing prevention/detection controls.
4. Rate severity, occurrence and detectability with explicit scales.
5. Prioritize severe and poorly controlled risks, not just the product score.
6. Assign actions, owners and verification; rescore after evidence.

**Key questions**
- How can this step fail?
- What is the worst credible effect?
- Can we prevent the cause rather than merely detect the result?

**Common failure**  
Spending hours debating whether a score is 6 or 7 while a catastrophic mode lacks an owner.

**Best combinations:** E021 premortem, M095 defense in depth from the atomic catalog, E066 PDSA.  
**Tension with:** E026 OODA in immediate crisis; stabilize first, then run structured FMEA.

**Mini-example**  
For an online course, failure modes include payment loss, access errors, incorrect reminders and privacy leakage; high-severity low-detectability cases receive preventive controls and drills.

**Update signal**  
Revise after design changes, incidents, near misses or control tests.

---

## E066 — PDSA/PDCA iterative improvement

**Catalog mapping:** M098, M105  
**Source basis:** S75, S76  
**Evidence status:** Foundational quality-improvement cycle; effective use requires prediction, measurement and learning about variation.

**Definition**  
Run small, theory-informed cycles that predict an effect, test under controlled conditions, study results and adapt the process or theory.

**Use when**
- a repeatable process needs incremental improvement;
- causes are partly known and feedback is available;
- changes should be tested before broad rollout;
- teams need disciplined learning from variation;

**Do not use as**
- a ritual checklist with no prediction;
- using tiny cycles when the system needs fundamental redesign;
- confusing “check” with pass/fail inspection only;

**Procedure**
1. Plan: define problem, theory, prediction, measure and test scope.
2. Do: run the smallest informative test and record deviations.
3. Study: compare results with prediction and examine variation.
4. Act: adopt, adapt, abandon or design the next cycle.
5. Document accumulated learning and standardize proven changes.
6. Escalate to redesign when cycles reveal structural limits.

**Key questions**
- What do we predict, and why?
- What variation is signal versus noise?
- What did the result teach about the underlying theory?

**Common failure**  
Changing several variables at once, seeing improvement and claiming knowledge of which change worked.

**Best combinations:** E004 causal reasoning, E063 lean flow, M101 after-action review from the atomic catalog.  
**Tension with:** E042 value innovation when incremental cycles optimize the wrong value proposition.

**Mini-example**  
A support team tests one new triage rule for a week, predicts faster resolution without more reopenings, studies both outcomes and adapts before wider rollout.

**Update signal**  
Change the working theory when repeated cycles fail or system conditions shift.

---
