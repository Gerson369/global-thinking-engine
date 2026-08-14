# Games, Information and Negotiation II

Version: 6.0.0

This file contains Expert Core cards E043–E048. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E043 — Nash equilibrium and best-response stability

**Catalog mapping:** M077  
**Source basis:** S46  
**Evidence status:** Formal game-theoretic concept; predictive value depends on game specification, information and behavioral assumptions.

**Definition**  
Identify an action profile in which no actor benefits from changing unilaterally given the others’ actions.

**Use when**
- several actors choose interdependently;
- a stable but undesirable outcome persists;
- policy or product design changes strategic responses;
- the question is why individually rational moves produce a collective result;

**Do not use as**
- a claim that players are perfectly rational;
- a guarantee that one equilibrium will be selected;
- a moral endorsement of the equilibrium outcome;

**Procedure**
1. Define players, actions, information and payoffs.
2. Estimate each player’s best response to plausible actions by others.
3. Locate stable response combinations and note multiple equilibria.
4. Test how incomplete information, bounded rationality or norms alter play.
5. Identify rule, payoff or information changes that move the equilibrium.
6. Monitor whether observed responses match the modeled game.

**Key questions**
- What is each actor’s best reply, not their stated preference?
- Is the bad outcome stable because unilateral change is punished?
- What rule change alters best responses?

**Common failure**  
Using game-theory language without specifying choices and payoffs.

**Best combinations:** E046 mechanism design, E048 commitment, E017 incentives.  
**Tension with:** E036 complex adaptation, where the game and payoffs evolve during play.

**Mini-example**  
Two departments may both overstate budget needs because honest restraint is punished if the other department inflates. The equilibrium changes only when allocation rules reward accuracy or use independent evidence.

**Update signal**  
Revise when player set, information, payoff structure or repeated interaction changes.

---

## E044 — Repeated games, reciprocity and cooperation

**Catalog mapping:** M083  
**Source basis:** S47  
**Evidence status:** Strong theoretical and experimental tradition; real-world cooperation depends on noise, institutions and horizon beliefs.

**Definition**  
Analyze how future interaction, reputation, reciprocity and punishment change incentives compared with a one-shot game.

**Use when**
- partners, teams or communities interact repeatedly;
- trust and reputation affect current behavior;
- short-term defection threatens long-term value;
- cooperation needs enforcement without a central authority;

**Do not use as**
- an assumption that relationships continue forever;
- a belief that retaliation always improves cooperation;
- a simplistic prescription to copy tit-for-tat in noisy settings;

**Procedure**
1. Estimate the probability and value of future interaction.
2. Identify observable cooperative and defective actions.
3. Assess monitoring accuracy and the risk of misunderstanding.
4. Design proportionate reciprocity, forgiveness and repair.
5. Protect against exploitation with credible boundaries.
6. Track reputation and whether the shadow of the future remains strong.

**Key questions**
- Will actors meet again and care about future access?
- Can cooperation and defection be observed accurately?
- How can accidental failure be distinguished from exploitation?

**Common failure**  
Using harsh punishment in a noisy system, creating an escalating cycle from one error.

**Best combinations:** E048 commitment, E052 psychological safety, E050 metric gaming.  
**Tension with:** E008 opportunity cost when preserving a relationship blocks better alternatives.

**Mini-example**  
A creator and sponsor can use transparent performance reporting, repeat-contract bonuses and a repair process for missed deliverables instead of optimizing each campaign as a one-shot bargain.

**Update signal**  
Update when exit becomes easy, monitoring degrades or future value falls.

---

## E045 — Signaling, screening and adverse selection

**Catalog mapping:** M080, M081  
**Source basis:** S48, S49  
**Evidence status:** Foundational information economics; application requires distinguishing costly signals from real capability and designing valid screens.

**Definition**  
Analyze markets where one side knows more, quality is hard to observe, and signals or screening rules affect who participates and what quality survives.

**Use when**
- buyers cannot easily judge quality before purchase;
- credentials, warranties, trials or guarantees communicate type;
- selection rules may exclude good participants or attract bad risks;
- a market risks deteriorating because quality is pooled;

**Do not use as**
- the assumption that every expensive action is an honest signal;
- a belief that credentials necessarily cause productivity;
- a reason to add screening cost without measuring error;

**Procedure**
1. Identify private information, decision rights and who bears failure.
2. Describe adverse-selection or moral-hazard pathways.
3. Evaluate candidate signals for observability, cost and differential cost by type.
4. Design screens such as trials, audits, staged access or warranties.
5. Measure false positives, false negatives and participation effects.
6. Check whether the signal changes behavior rather than merely reveals it.

**Key questions**
- Who knows what, and when?
- Can low-quality actors imitate the signal cheaply?
- Does the screen remove valuable cases along with bad ones?

**Common failure**  
Treating popularity, price or a certificate as proof of quality without testing separation.

**Best combinations:** E038 five forces, E047 negotiation, E050 metric gaming.  
**Tension with:** E052 psychological safety when excessive monitoring suppresses truthful disclosure.

**Mini-example**  
A coaching marketplace can reduce lemons through supervised sample sessions, verified outcomes and refund guarantees, while auditing whether strict screening excludes unconventional but effective coaches.

**Update signal**  
Revise with observed default, complaint, conversion and screen-error rates.

---

## E046 — Mechanism design and incentive compatibility

**Catalog mapping:** M084  
**Source basis:** S50  
**Evidence status:** Formal economic-design field; practical mechanisms require behavioral, legal and operational testing.

**Definition**  
Design rules so that participants pursuing their own interests reveal useful information or choose actions that advance the system objective.

**Use when**
- a metric or process is being gamed;
- allocation, matching, voting, pricing or ranking rules must be designed;
- participants have private information;
- outcomes depend more on rules than on persuasion;

**Do not use as**
- a claim that people are only self-interested;
- a mechanism optimized for one metric while ignoring legitimacy or equity;
- a paper design that cannot be administered or audited;

**Procedure**
1. Define the social or organizational objective and constraints.
2. Identify participants, private information and possible manipulations.
3. Specify desired truthful reports or actions.
4. Test incentive compatibility: is honesty or desired behavior a best response?
5. Check participation, budget, fairness, collusion and robustness constraints.
6. Pilot the mechanism and search for exploits before scaling.

**Key questions**
- What behavior is optimal under the rule as written?
- What information must participants reveal, and why would they reveal it truthfully?
- Which loophole would a sophisticated participant exploit?

**Common failure**  
Designing rewards from the administrator’s perspective while ignoring the participant’s best response.

**Best combinations:** E043 equilibrium, E050 Goodhart, E022 red team.  
**Tension with:** E051 intrinsic motivation when heavy incentives crowd out autonomy or purpose.

**Mini-example**  
A referral program should reward verified retained customers, cap self-dealing, delay payout until quality is observable and test whether the rule attracts low-fit leads.

**Update signal**  
Change the rule when gaming, collusion, exclusion or administrative cost exceeds the intended gain.

---

## E047 — BATNA and principled negotiation

**Catalog mapping:** M082, M080, M081  
**Source basis:** S51  
**Evidence status:** Authoritative negotiation framework with broad practice use; outcomes remain context and power dependent.

**Definition**  
Negotiate from interests and objective criteria while comparing every agreement with the best realistic alternative to no deal.

**Use when**
- the user must accept, reject or reshape an agreement;
- positions are deadlocked but underlying interests may differ;
- power depends on outside options;
- multi-issue trades can create value;

**Do not use as**
- confusing BATNA with the ideal outcome;
- revealing sensitive alternatives without strategic reason;
- assuming every conflict has a win-win solution;

**Procedure**
1. Clarify interests, constraints and relationship goals.
2. Generate and improve realistic no-deal alternatives.
3. Estimate the other side’s alternatives and reservation point cautiously.
4. Separate people from the problem and explore issue trades.
5. Use objective criteria where interests conflict.
6. Compare the package with BATNA, implementation risk and enforcement.

**Key questions**
- What will I actually do if no agreement is reached?
- Which interests differ enough to support a trade?
- What criterion can both sides defend publicly?

**Common failure**  
Entering negotiation with a weak or imaginary BATNA and accepting terms because of sunk time.

**Best combinations:** E045 information asymmetry, E048 commitment, E008 opportunity cost.  
**Tension with:** E044 repeated games when maximizing this deal harms future cooperation.

**Mini-example**  
Before renegotiating a vendor contract, the buyer qualifies a second supplier, values switching cost, separates price from service-level issues and accepts only a package superior to the realistic alternative.

**Update signal**  
Update as alternatives, deadlines, authority or implementation risk change.

---

## E048 — Credible commitment, threats and focal points

**Catalog mapping:** M077, M081, M083  
**Source basis:** S52  
**Evidence status:** Foundational strategic-interaction concepts; credibility depends on observable constraints and shared expectations.

**Definition**  
Shape others’ expectations through commitments that are costly to reverse, threats or promises that are rational to carry out, and salient coordination points.

**Use when**
- a promise or threat lacks credibility;
- coordination is needed without direct communication;
- negotiation depends on deadlines or irreversible moves;
- strategic ambiguity and commitment strength must be balanced;

**Do not use as**
- bluffing without capacity or willingness;
- creating irreversible commitments before uncertainty is reduced;
- assuming the same focal point is salient across cultures or groups;

**Procedure**
1. Define the response you want from other actors.
2. Ask whether carrying out the promise or threat remains rational later.
3. Identify commitment devices: contracts, escrow, public stakes, staged investment or delegated authority.
4. Assess accidental escalation and loss of flexibility.
5. Find legitimate focal points such as standards, precedents or round numbers.
6. Test how an opponent could doubt, circumvent or exploit the commitment.

**Key questions**
- Why should the other side believe this action will occur?
- What option must be removed to make the commitment credible?
- Is the coordination point truly shared?

**Common failure**  
Making dramatic threats that would be too costly to execute, thereby weakening future credibility.

**Best combinations:** E043 equilibrium, E047 BATNA, E020 bounded optionality.  
**Tension with:** M060 reversible-versus-irreversible reasoning from the atomic catalog; commitment gains leverage by sacrificing options.

**Mini-example**  
A launch deadline becomes credible when suppliers are booked, customers are informed and cancellation has visible cost—not when leaders merely repeat the date.

**Update signal**  
Reassess when execution capacity, outside options or the audience’s beliefs change.

---
