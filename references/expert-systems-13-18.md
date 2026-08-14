# Systems, Strategy and Incentives

Version: 6.0.0

This file contains Expert Core cards E013–E018. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E013 — Bottleneck and Theory of Constraints

**Catalog mapping:** M017–M018  
**Source basis:** S14  
**Evidence status:** Influential operations framework; strongest where throughput and dependencies are observable.

**Definition**  
Total system output is limited by one or a small number of constraints; improving non-constraints may create inventory, delay or waste without increasing throughput.

**Use when**
- work queues accumulate;
- many improvements fail to change total results;
- a process has dependent stages;
- capacity is scarce at a specific point;
- teams optimize utilization locally.

**Procedure**
1. Define the system goal and throughput measure.
2. Locate where demand persistently exceeds effective capacity.
3. Exploit the constraint: remove avoidable idle time and defects.
4. Subordinate other work to protect the constraint.
5. Elevate capacity only after exploitation and subordination.
6. Once the constraint moves, repeat the analysis.

**Key questions**
- What currently limits the whole system?
- Where is work waiting rather than flowing?
- Are upstream teams producing more than the constraint can use?
- Will this improvement move the constraint?

**Common failure**  
Assuming every problem has one permanent bottleneck or confusing the loudest complaint with the throughput constraint.

**Best combinations:** E002 systems thinking, E010 safety margin, E015 feedback loops.  
**Tension with:** E036 complex adaptation when constraints are mobile and behavior changes rapidly. Use short observation cycles.

**Mini-example**  
In a content pipeline, writing faster does not increase published quality if review and editing are the constraint. More drafts merely create work-in-progress and longer delays.

---

## E014 — Leverage points

**Catalog mapping:** M026  
**Source basis:** S03, S02  
**Evidence status:** Systems intervention heuristic; leverage rank is context-dependent.

**Definition**  
Identify places where changing information, feedback, rules, incentives, goals or paradigms can alter system behavior more than adjusting surface parameters.

**Use when**
- repeated parameter changes have weak effects;
- the system resists reform;
- information reaches decision makers too late;
- incentives or rules recreate the problem;
- the stated goal conflicts with actual behavior.

**Procedure**
1. Map the key system behavior and feedback structure.
2. List candidate interventions from parameters to goals and assumptions.
3. Estimate reach, delay, resistance, reversibility and side effects.
4. Prefer interventions that change decision quality or feedback, not merely volume.
5. Test cautiously; high leverage can amplify harm.
6. Monitor adaptation and unintended effects.

**Key questions**
- Are we adjusting numbers while rules and goals remain unchanged?
- Who receives what information, and when?
- Which incentive or rule keeps regenerating the pattern?
- What would the system resist most strongly?

**Common failure**  
Calling an easy action “high leverage” because it is convenient. True leverage often requires difficult changes to rules, power or purpose.

**Best combinations:** E002 systems thinking, E017 incentives, E024 sensitivity analysis.  
**Tension with:** E025 minimum viable experiment because deep structural changes may be hard to test safely. Start with information-flow or rule pilots.

**Mini-example**  
Publishing more content is a parameter change. Changing the review signal from raw views to qualified retention and repeat audience may alter topic selection, production and long-term audience quality.

---

## E015 — Feedback loops

**Catalog mapping:** M023–M025  
**Source basis:** S02, S04  
**Evidence status:** Core system-dynamics concept.

**Definition**  
A reinforcing loop amplifies change; a balancing loop opposes deviation or approaches a limit. Delays determine whether correction is stable, slow or oscillatory.

**Use when**
- growth, decline, panic, trust or capability accelerates;
- an intervention causes oscillation or overshoot;
- a metric influences behavior that later changes the metric;
- repeated success makes future success easier;
- corrective action appears ineffective at first.

**Procedure**
1. Name the focal variable.
2. Trace causal links back to the starting variable.
3. Mark each link positive or negative.
4. Determine whether the full loop reinforces or balances.
5. Add delays and limiting conditions.
6. Identify where measurement or action can interrupt harmful loops or strengthen useful ones.

**Key questions**
- What makes the next cycle stronger or weaker?
- Which loop dominates now, and what may dominate later?
- Where is delayed feedback causing overreaction?
- What limit will eventually slow growth?

**Common failure**  
Labeling any sequence a feedback loop without closing the causal circle.

**Best combinations:** E019 compounding, E035 tipping points, E014 leverage.  
**Tension with:** E004 causal reasoning when links are speculative. Treat the loop as a hypothesis and test key links.

**Mini-example**  
Better onboarding raises early success; success increases engagement; engagement produces more useful data; better data improves onboarding. The loop can compound, but only until support capacity or audience fit becomes limiting.

---

## E016 — Game-theoretic response

**Catalog mapping:** M077, M083  
**Source basis:** S15  
**Evidence status:** Formal strategic framework; real-world use must relax perfect-rationality assumptions.

**Definition**  
Evaluate a decision by considering the available moves, information, payoffs and likely responses of other actors whose choices affect the outcome.

**Use when**
- competitors, partners, regulators or platforms can react;
- commitments, threats or cooperation matter;
- one action changes another actor’s incentives;
- interaction repeats and reputation matters;
- a “best move” depends on what others do.

**Procedure**
1. Identify players and the decision each controls.
2. Map their plausible goals, constraints and information.
3. List credible actions and responses.
4. Distinguish one-shot from repeated interaction.
5. Analyze commitments, signaling, cooperation and retaliation.
6. Seek robust moves that perform acceptably across plausible responses.
7. Update when behavior reveals actual payoffs.

**Key questions**
- What will they do after observing our move?
- Is a threat or promise credible?
- Can rules be changed so cooperation becomes rational?
- What happens if players are boundedly rational or mistaken?

**Common failure**  
Assuming all actors maximize one simple payoff or can calculate the same model.

**Best combinations:** E017 incentives, E003 second-order, E023 scenarios.  
**Tension with:** E027 design thinking when collaboration is possible. Do not frame every relationship as adversarial.

**Mini-example**  
A platform creator copying a trend may gain short-term reach, but if every creator copies it, differentiation falls and the platform may change distribution rules. Strategy depends on likely collective response.

---

## E017 — Incentive and agency analysis

**Catalog mapping:** M078–M080  
**Source basis:** S16  
**Evidence status:** Strong economics and organization-theory lineage; human motivation also includes norms, identity and intrinsic goals.

**Definition**  
Analyze how rewards, penalties, information and control rights shape behavior, especially when the person acting does not bear the full consequences.

**Use when**
- metrics are gamed;
- managers and executors want different outcomes;
- one party has more information;
- responsibility and authority are separated;
- stated values conflict with repeated behavior.

**Procedure**
1. Identify the principal, agent and affected stakeholders.
2. Record what each party gains, loses, knows and controls.
3. Compare the measured target with the true outcome.
4. Predict gaming, adverse selection and moral hazard.
5. Add balanced measures, transparency, review and shared downside where appropriate.
6. Check effects on intrinsic motivation and trust.

**Key questions**
- What behavior is actually rewarded?
- Who receives the upside and who bears the downside?
- What private information can be hidden?
- Can the actor improve the metric while harming the goal?

**Common failure**  
Reducing all behavior to money or adding surveillance that destroys trust and learning.

**Best combinations:** E014 leverage points, E016 game theory, E031 confirmation-bias control.  
**Tension with:** E027 design thinking. User needs and actor incentives must both be satisfied for durable adoption.

**Mini-example**  
Paying support staff only for ticket closure speed encourages premature closure. A better system includes resolution quality, repeat-contact rate and customer outcome.

---

## E018 — Path dependence

**Catalog mapping:** M069  
**Source basis:** S17  
**Evidence status:** Established concept in economics, technology and institutions; not every historical sequence creates lock-in.

**Definition**  
Earlier choices change later costs, capabilities, expectations and available options, causing history to influence which future paths remain practical.

**Use when**
- switching costs rise over time;
- standards, habits or networks create lock-in;
- early choices seem small but shape architecture;
- capability accumulation narrows future options;
- “starting over” is unrealistic.

**Procedure**
1. Identify the current choice and future decisions it affects.
2. Map switching costs, learning effects and complementary investments.
3. Identify thresholds after which reversal becomes difficult.
4. Preserve interoperability, modularity or exit rights where valuable.
5. Distinguish beneficial commitment from accidental lock-in.
6. Set review points before irreversibility increases.

**Key questions**
- Which doors open or close after this decision?
- What will become expensive to change?
- Are network or learning effects reinforcing the path?
- Can architecture remain modular?

**Common failure**  
Claiming that any sequence is irreversible. Many paths can be changed if switching benefits exceed costs.

**Best combinations:** E008 opportunity cost, E034 long-horizon reasoning, E020 optionality.  
**Tension with:** E025 experimentation. Experiments should avoid creating unintended permanent dependencies.

**Mini-example**  
Choosing a proprietary data structure may speed the first release but later lock workflows, integrations and staff skills into one vendor ecosystem.

---
