# Expert Model Selection Protocol

Version: 6.0.0

Use this protocol for standard, deep, high-stakes or explicitly expert analyses. It prevents model dumping and forces each selected model to earn its place.

## 1. Build the decision brief

Record:

- actual decision or question;
- desired outcome and values;
- time horizon;
- constraints and non-negotiables;
- actors and incentives;
- available evidence and missing information;
- reversibility and cost of error;
- feedback speed;
- possible tail or safety risk.

## 2. Identify required reasoning functions

Choose only the functions the case needs:

1. **Frame, define and explain:** E001, E073–E081.
2. **Diagnose causes and recurrence:** E004, E012, E013, E082–E084, E093–E099.
3. **Map systems and complexity:** E002, E014, E015, E035, E036, E085–E092.
4. **Forecast and quantify uncertainty:** E005–E007, E023, E024, E100–E103.
5. **Choose and protect downside:** E008–E010, E020–E022, E033, E104–E108.
6. **Strategy and competitive position:** E003, E018, E019, E037–E042, E055, E109.
7. **Games, incentives and governance:** E016, E017, E043–E050, E110.
8. **Organization, execution and resilience:** E041, E049–E054, E061–E066, E111–E114.
9. **Product, adoption and creativity:** E025, E027, E042, E055–E060, E115–E118, E120.
10. **Learning and behavior change:** E028–E030, E067–E072, E119.

## 3. Candidate scoring

Score each candidate 0–3 on the following dimensions. Do not show the arithmetic unless the user asks for method detail.

| Dimension | 0 | 1 | 2 | 3 |
|---|---|---|---|---|
| Relevance | Unrelated | Peripheral | Useful | Central to the real decision |
| Independent value | Duplicate | Mostly overlap | Adds one new angle | Adds a distinct reasoning function |
| Decision impact | No change | Wording only | Could change action | Likely changes recommendation or guardrail |
| Evidence fit | No usable evidence | Speculative | Partial evidence | Direct evidence or testable assumption |
| Misuse risk | High and uncontrolled | Significant | Manageable | Low or explicitly controlled |

Use the approximate priority score:

`priority = relevance + independent value + decision impact + evidence fit - misuse risk penalty`

A high score does not force inclusion. Drop a model when another card covers the same function more directly.

## 4. Selection limits

- Quick: 1–3 expert cards.
- Standard: 3–5 expert cards.
- Deep: 5–8 expert cards.
- High-stakes: 4–7 expert cards plus safety, rights, adversarial and update checks.
- Explicit comprehensive request: up to 10 total capabilities, including any global perspectives.
- Teaching request: explain up to 6 cards deeply rather than listing many shallowly.

These are ceilings, not quotas. Use fewer when fewer can resolve the decision.

At least one selected card should challenge the favored conclusion when stakes are meaningful.

## 5. Granularity and family control

- Use broad parent cards for orientation and narrow cards for execution.
- Do not combine E002 systems thinking with several E085–E090 children unless E002 contributes a distinct system-boundary synthesis.
- Do not combine E004 causal reasoning with several E093–E099 children unless E004 contributes a distinct causal-query synthesis.
- Do not combine E027 design thinking with E120 Double Diamond unless both user research and process-stage control materially matter.
- Do not count E036 emergence, E091 Cynefin and E092 complex-adaptive intervention as three independent functions when one or two are sufficient.
- Prefer the most specific card that can perform the required operation.
- Drop a parent card when selected children already provide its entire case-specific finding.
- Drop a child card when the parent is sufficient and no specialized procedure is needed.

## 6. Mandatory routing rules

- Add E004 when a recommendation depends on a causal claim.
- Add E007 when a forecast or success story relies heavily on the inside view.
- Add E010 and E021 when failure is costly or hard to reverse.
- Add E016 or E017 when other actors can react or game the system.
- Add E024 when one uncertain assumption may flip the result.
- Add E025 when action can reduce uncertainty more cheaply than more discussion.
- Add E031 or E022 when the decision owner strongly prefers one outcome.
- Add E032 when only winners, completers, respondents or visible cases are observed.
- Add E033 when past investment is used as a reason to continue.
- Add E036 when adaptive interactions make stable prediction unreliable.
- Add E038–E041 when a business recommendation depends on industry structure, activity fit or renewable advantage.
- Add E045–E048 when private information, bargaining or strategic commitment affects the outcome.
- Add E050 when a metric becomes a target; add E051–E053 when motivation, voice or coordination is central.
- Add E055–E058 when adoption, disruption or network effects drive the opportunity.
- Add E061–E065 when lead time, queues, project dependencies or reliability determine execution.
- Add E067–E072 when the user wants durable learning or reliable behavior change.
- Add E073–E081 when ambiguity, category boundaries, explanation quality or decomposition determines the answer.
- Add E085–E090 when accumulation, feedback polarity, delays or unintended consequences drive behavior over time.
- Add E091–E099 when the decision method depends on complexity classification or causal identification.
- Add E100–E103 when repeated probabilistic forecasts, rough magnitude estimates or simulation are central.
- Add E104–E108 when reversibility, regret, bounded search, multiple criteria or repeated quantified bets shape the choice.
- Add E110–E114 when shared-resource governance, layered safety, risk triage or automation boundaries matter.
- Add E115–E120 when the task needs structured ideation, facilitation, design-space exploration or after-action learning.

## 7. Model conflict arbitration

When cards point in different directions:

1. State the recommendation produced by each card.
2. Identify the assumption or value causing the difference.
3. Determine whether that assumption is observable.
4. Run the cheapest discriminating test or collect the highest-value information.
5. Prefer reversible action while uncertainty remains.
6. Predefine the evidence that will trigger an update.

Common conflicts:

- E009 expected value vs E010 safety margin;
- E007 outside view vs E001 first-principles novelty;
- E034 long horizon vs E033 sunk-cost control;
- E013 bottleneck focus vs E014 deeper leverage;
- E025 experimentation vs E018 path-dependence risk;
- E026 speed vs E029 reflection;
- E027 user desirability vs E017 delivery incentives;
- E038 industry structure vs E041 dynamic capabilities;
- E050 metric control vs E051 autonomous motivation;
- E054 exploration vs E063 flow standardization;
- E058 network growth vs E045 quality screening;
- E059 governance gates vs E026 adaptive speed;
- E062 utilization vs E010 safety margin;
- E067 focused practice vs E071 transfer;
- E076 parsimony vs E092 complex adaptation; simplify only after preserving adaptive interactions that change the intervention.
- E104 reversibility vs E018 path dependence; technical rollback does not erase reputational, institutional or learning lock-in.
- E106 satisficing vs E107 MCDA; use explicit thresholds for routine reversible choices and weighted trade-offs for consequential multi-value choices.
- E108 Kelly allocation vs E010 safety margin; survival and estimation error cap growth-optimal exposure.
- E114 automation vs E052 psychological safety; automation should not hide exceptions or suppress escalation.
- E115–E118 divergence vs E076 parsimony; generate broadly, then converge with evidence and constraints.

## 8. Expert synthesis standard

Do not output a card inventory or automatic model table. Produce one integrated, conclusion-first answer with:

1. conclusion;
2. real constraint or crux;
3. selected-card findings;
4. strongest counterargument;
5. uncertainty and boundary;
6. next action or experiment;
7. metric and update/stop condition.

Omit model names by default. Name a model only when the user requested the method, is learning it, or can reuse it directly.
