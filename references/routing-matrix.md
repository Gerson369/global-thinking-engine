# Routing Matrix

Use this file when the problem is broad, high stakes, ambiguous, or likely to benefit from more than one model family.

## 1. Routing algorithm

Before routing, apply the activation gate in `SKILL.md`. Simple factual, rewriting, summarization, calculation and deterministic execution tasks should not be expanded into a multi-model analysis.

### A. Identify the user's job

Choose one primary job:

- understand;
- diagnose;
- choose;
- forecast;
- strategize;
- design;
- negotiate;
- execute;
- learn.

### B. Classify the environment

| Environment | Signal | Default response |
|---|---|---|
| Clear | Stable cause and effect, known procedure | Apply best practice and verify compliance. |
| Complicated | Expert analysis can find a good answer | Analyze, compare, and optimize. |
| Complex | Many adaptive interactions and delayed feedback | Probe with safe-to-fail experiments and learn. |
| Chaotic | Immediate instability or danger | Stabilize first, then sense and adapt. |
| Confused | Mixed or unclear domains | Decompose before selecting a method. |

### C. Rate the decision

Record:

- reversible or irreversible;
- low or high cost of error;
- fast or delayed feedback;
- single actor or strategic interaction;
- data-rich or uncertain;
- local process or wider system;
- ordinary distribution or possible fat-tail risk.

### D. Choose a balanced set

Select the smallest set that covers the needed functions:

1. framing;
2. diagnosis or systems;
3. evidence or uncertainty;
4. incentives, time, or strategy;
5. adversarial check;
6. action and learning.

### E. Prefer the Expert Core 120

For standard, deep, high-stakes or explicitly expert work, route first through these expert capabilities. The third layer completes expert coverage for framing, system dynamics, causal identification, forecasting discipline, decision architecture, resilience, creativity and reflective execution. Use atomic M-models primarily as the compact map or when the user explicitly asks for the catalog.

| Problem signal | Preferred expert cards |
|---|---|
| Novel or assumption-heavy problem | E001, E007, E012, E025 |
| Root-cause or causal claim | E004, E012, E024, E032 |
| Complex recurring system | E002, E013, E014, E015, E036 |
| Forecast or uncertain decision | E005, E006, E007, E009, E023, E024 |
| Irreversible or high-downside choice | E010, E020, E021, E022, E033 |
| Strategy with adaptive actors | E003, E016, E017, E018, E034 |
| Product, content or service discovery | E027, E025, E031, E032 |
| Crisis or fast-changing environment | E026, E010, E036 |
| Learning, reflection or overloaded workflow | E028, E029, E030 |
| Long-term growth or capability building | E019, E034, E015, E018 |
| Sudden acceleration, saturation or collapse | E035, E015, E010, E036 |
| Industry or competitive positioning | E037, E038, E039, E040, E041, E042 |
| Strategic interaction or negotiation | E043, E044, E045, E046, E047, E048 |
| Organization, metrics or motivation | E049, E050, E051, E052, E053, E054 |
| Innovation, adoption or platform | E055, E056, E057, E058, E059, E060 |
| Operations, flow or reliability | E061, E062, E063, E064, E065, E066 |
| Skill learning or behavior change | E067, E068, E069, E070, E071, E072 |
| Ambiguous definition or confused framing | E073, E074, E075, E080, E081 |
| Explanation or structured diagnosis | E079, E081, E082, E083, E084 |
| Accumulation, loops or delayed effects | E085, E086, E087, E088, E089, E090 |
| Complexity or causal identification | E091, E092, E093, E094, E095, E096, E097, E098, E099 |
| Forecast process or rough quantitative estimate | E100, E101, E102, E103 |
| Decision process, reversibility or allocation | E104, E105, E106, E107, E108 |
| Shared resources, safety or automation | E110, E111, E112, E113, E114 |
| Creative search, facilitation or review | E115, E116, E117, E118, E119, E120 |


## 2. Problem-to-model routes

| Problem type | Primary models | Useful checks | Expected output |
|---|---|---|---|
| Definition or explanation | M002, M003, M010 | M005, M006 | Definition, boundary, mechanism, example. |
| Vague problem | M013, M012, M002 | M003, M115 | Reframed question and missing information. |
| Root-cause diagnosis | M016, M014, M021, M018 | M036, M038, M025 | Symptom, causal hypotheses, tests, bottleneck. |
| Repeating operational failure | M017, M018, M027, M090 | M025, M101 | Constraint, failure pattern, control, review loop. |
| Two-option decision | M056, M055, M060, M065 | M062, M063, M050 | Recommendation, conditions, downside, exit. |
| Many-option prioritization | M020, M019, M057, M065 | M017, M059 | Criteria, ranking, resource allocation. |
| High-stakes irreversible choice | M060, M061, M062, M087 | M096, M059, M093 | Conservative choice, staged commitment, stop rule. |
| Forecast | M045, M046, M044, M049 | M047, M050, M054 | Scenarios, ranges, indicators, update rule. |
| Project estimate | M046, M048, M053, M104 | M050, M087 | Range, assumptions, schedule risk, review date. |
| Complex strategy | M021, M031, M067, M077 | M069, M073, M087 | Strategic choice, experiments, reactions, triggers. |
| Competitive strategy | M076, M077, M081, M085 | M067, M069, M096 | Advantage, likely response, durable position. |
| Business growth | M017, M023, M019, M070 | M042, M057, M099 | Growth constraint, loop, test, metric. |
| Product design | M109, M107, M100, M099 | M038, M119, M042 | User job, prototype, evidence, guardrail. |
| Content strategy | M109, M019, M081, M099 | M041, M023, M042 | Audience job, angle, experiment, quality metric. |
| Pricing | M057, M055, M077, M081 | M067, M042, M050 | Price logic, response, long-term effect. |
| KPI or incentive design | M042, M078, M079, M021 | M030, M024, M084 | Target, gaming risk, guardrail, review cadence. |
| Negotiation | M082, M077, M080, M081 | M083, M078, M060 | BATNA, interests, trades, credible commitments. |
| Team conflict | M002, M009, M078, M080 | M083, M102 | Facts, interests, incentive mismatch, agreement. |
| Risk review | M087, M088, M090, M092 | M091, M095, M093 | Failure paths, controls, early warning, stop rule. |
| Crisis | M031, M097, M095 | M096, M105 | Stabilization, next observation, decision owner. |
| Process improvement | M017, M018, M103, M098 | M025, M106, M101 | Bottleneck, WIP change, test, review. |
| Learning plan | M115, M116, M117, M118 | M119, M120, M068 | Diagnosis, practice design, feedback, review. |
| Creative ideation | M110, M111, M112, M114 | M055, M038, M109 | Diverse options, selection test, prototype. |
| Claim evaluation | M033, M034, M038, M039 | M041, M045, M009 | Evidence quality, alternatives, confidence. |
| Personal life choice | M056, M060, M063, M073 | M068, M069, M087 | Preference-aware choice, trial path, guardrails. |

## 3. Mandatory additions

- Add M077 or M078 when other actors can respond strategically.
- Add M067 when an intervention changes future behavior or incentives.
- Add M045 or M046 when the user relies on success stories or forecasts.
- Add M042 when metrics, rankings, targets, or platform optimization are involved.
- Add M025 when feedback is delayed.
- Add M087 and M093 for large projects or commitments.
- Add M092 and M096 when ruin or fat-tail harm is plausible.
- Add M059 when more information could change a costly decision.
- Add M099 or M100 when uncertainty is better reduced through action than discussion.

## 4. De-duplication

- M001 first principles and M016 root cause are not interchangeable: one reconstructs from fundamentals; the other diagnoses recurrence.
- M021 systems thinking is the map; M023-M025 describe specific dynamic structures.
- M045 base rate and M046 outside view are related: base rate supplies frequency; outside view changes the forecasting stance.
- M055 expected value chooses among quantified outcomes; M062 safety margin protects against error.
- M067 second-order thinking traces consequences; M030 unintended consequences emphasizes wider effects.
- M087 premortem imagines this plan's failure; M088 red team actively attacks it.
- M097 OODA suits dynamic competition; M098 PDCA suits controlled process improvement.
- M107 design thinking begins with human need; M109 Jobs to Be Done defines the progress being sought.

## 5. Conflict resolution

When models disagree:

1. identify the conflicting assumptions;
2. determine which assumption is observable;
3. design the cheapest discriminating test;
4. choose a reversible action while learning;
5. set a date or threshold for updating the conclusion.

## 6. Default depth

- Quick: 1–3 total capabilities and one action.
- Standard: 3–5 total capabilities, counterargument, risk and action plan.
- Deep: 5–8 total capabilities, scenarios, sensitivity, adversarial review and stop conditions.
- Explicit comprehensive request: up to 10 capabilities.
- Catalog request: explain families without pretending every model is applicable.
- Global perspectives: normally zero; at most one in quick or standard mode and two in deep mode.

## 7. Global perspective routes

Read `references/global-perspective-selection-protocol.md` only when a value, cultural, historical, relational, interpretive or computational blind spot can materially change the decision.

| Signal | Optional global perspective | Required pairing |
|---|---|---|
| Structural momentum or unfavorable field | G001, G002 or G006 | Systems, incentives or strategic-response evidence |
| Proportionality, polarization or oscillation | G003 or G005 | Sensitivity, rights or feedback analysis |
| Knowing–doing gap | G004 | Experiment, implementation or double-loop learning |
| Moral judgment under context | G008 | Rights, consequences and stakeholder facts |
| Consent, dignity or protected boundaries | G009 | Current law or professional standards when applicable |
| Distributed welfare and harm | G010 | Distribution, probability and uncertainty analysis |
| Institutional fairness | G011 | Real affected-party evidence |
| Community, belonging or repair | G012 or G013 | Rights, incentives and governance analysis |
| Interdependent conditions or identity lock-in | G014 or G015 | Causal, systems and update checks |
| Competing partial perspectives | G016, G017 or G018 | Triangulation and evidence-quality checks |
| Slow historical structure | G019 | Outside view, path dependence and current evidence |
| Future generations or irreversible inheritance | G020 | Stocks, safety margin and governance |
| Purpose hierarchy or essential goods | G021 | Rights, consequences and specialist authority |
| Signal, noise or lossy representation | G022 | Bayesian, measurement or map–territory analysis |
| Infeasible optimization or scale explosion | G023 | Satisficing, decomposition and validation |
| Persistent structural contradiction | G024 | Systems, stakeholder and unintended-consequence analysis |

Do not select a global perspective when it only restates an Expert Core finding in cultural language.
