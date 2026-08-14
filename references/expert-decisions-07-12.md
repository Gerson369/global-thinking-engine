# Decision and Evidence II

Version: 6.0.0

This file contains Expert Core cards E007–E012. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E007 — Base rate and outside view

**Catalog mapping:** M045–M046  
**Source basis:** S08, S10  
**Evidence status:** Strong decision and forecasting evidence; quality depends on reference-class selection.

**Definition**  
Estimate what normally happens in comparable cases before allowing the unique inside story to dominate the forecast.

**Use when**
- a plan relies on optimism, talent or a compelling narrative;
- project cost, duration or success is forecast;
- success stories are more visible than failures;
- the user says “this case is different” without quantified evidence;
- a probability is needed under uncertainty.

**Procedure**
1. Define the target outcome precisely.
2. Find the broadest genuinely comparable reference class.
3. Record its outcome distribution or failure rate.
4. Narrow only when evidence shows material differences.
5. Adjust for case-specific information explicitly.
6. Compare the outside-view forecast with the inside-view plan.
7. Explain the remaining gap.

**Key questions**
- What happened to similar people, projects or products?
- Which reference class was chosen, and could another be more appropriate?
- What verified feature justifies departing from the base rate?

**Common failure**  
Using an irrelevant broad average or selecting a favorable class after seeing the desired conclusion.

**Best combinations:** E006 Bayesian updating, E023 scenario planning, E032 survivorship bias.  
**Tension with:** E001 first principles. Resolve by using the outside view as a prior and first-principles evidence as a justified adjustment.

**Mini-example**  
Before accepting an aggressive software deadline, compare with actual completion distributions for similar scope and team maturity, then adjust for concrete differences rather than enthusiasm.

---

## E008 — Opportunity cost

**Catalog mapping:** M056  
**Source basis:** S12  
**Evidence status:** Core economic decision concept.

**Definition**  
The relevant cost of choosing an option includes the value of the best feasible alternative that must be given up.

**Use when**
- time, attention, capital or reputation is scarce;
- an option appears free because no cash changes hands;
- several good projects compete for the same capacity;
- continuing one path prevents learning or entry elsewhere;
- prioritization is unclear.

**Procedure**
1. Define the scarce resource.
2. List realistic alternatives, including doing nothing.
3. Identify the best foregone alternative.
4. Compare incremental future benefits and costs, not historical spending.
5. Include switching, coordination and delay costs.
6. Revisit the comparison when constraints or alternatives change.

**Key questions**
- What cannot be done if this is chosen?
- Is the comparison against a real alternative or an imaginary ideal?
- Which resource is actually binding?
- What future option is being closed?

**Common failure**  
Comparing the chosen option with zero rather than the next-best use of resources.

**Best combinations:** E009 expected value, E013 bottleneck, E033 sunk-cost control.  
**Tension with:** E034 long-horizon reasoning when short-term alternatives look attractive. Compare on a common time horizon.

**Mini-example**  
A “free” weekly meeting costs the combined focused time of everyone attending and may displace customer work, analysis or recovery. Its value must exceed that best alternative use.

---

## E009 — Expected value

**Catalog mapping:** M055, M058  
**Source basis:** S11, S38  
**Evidence status:** Formal decision-analysis method under stated probabilities and utilities.

**Definition**  
Compare uncertain options by weighting each outcome’s value by its probability, while separately checking ruin, ethics, liquidity and non-linear utility.

**Use when**
- options have different probabilities and payoffs;
- repeated decisions can be evaluated consistently;
- a decision tree can represent sequence and uncertainty;
- intuition overweights vivid outcomes;
- upside and downside need a common frame.

**Procedure**
1. Define options and relevant outcomes.
2. Estimate probabilities or defensible ranges.
3. Value outcomes in the units that matter to the decision maker.
4. Compute or compare probability-weighted value.
5. Test sensitivity to uncertain probabilities and values.
6. Apply ruin, ethical, legal and capacity constraints.
7. Prefer reversible tests when estimates are weak.

**Key questions**
- Which outcome branches are missing?
- Are probabilities independent or conditional?
- Is money an adequate measure of value here?
- Could one downside make the average irrelevant?

**Common failure**  
Using expected monetary value as the sole rule for one-off existential decisions or pretending uncertain inputs are precise.

**Best combinations:** E005 distributions, E010 safety margin, E024 sensitivity analysis.  
**Tension with:** E020 antifragility when tail structure matters more than the mean.

**Mini-example**  
A content experiment with a low production cost, modest downside and a small chance of discovering a repeatable format may have positive expected learning value even if the first video is unlikely to perform well.

---

## E010 — Safety margin

**Catalog mapping:** M062, M096  
**Source basis:** S13, S05; engineering lineage is broader than these works  
**Evidence status:** Cross-domain robustness principle, not a universal fixed percentage.

**Definition**  
Create a buffer between estimated requirements and actual limits so errors, delays, variation and bad luck do not immediately cause failure.

**Use when**
- inputs are uncertain;
- failure is costly or irreversible;
- estimates have long tails;
- several dependencies can fail together;
- recovery capacity is limited.

**Procedure**
1. Identify the failure threshold.
2. Estimate uncertainty and likely correlated errors.
3. Choose a buffer based on consequence, not habit.
4. Protect time, cash, capacity, quality or safety as appropriate.
5. Define when the buffer may be consumed and who can authorize it.
6. Monitor buffer burn and update early.

**Key questions**
- How wrong can the estimate be before failure?
- Which uncertainties are correlated?
- Does the buffer merely hide a broken process?
- What is the cost of too much conservatism?

**Common failure**  
Adding arbitrary padding to every task, which encourages hidden slack and does not protect the true constraint.

**Best combinations:** E005 distributions, E013 bottleneck, E021 premortem.  
**Tension with:** E025 minimum viable experiment. Keep experiments small while maintaining strict safety boundaries.

**Mini-example**  
A launch plan should not use 100% of team capacity. Reserve capacity for defects and integration surprises, but place the buffer at the system level rather than inflating every estimate independently.

---

## E011 — Inversion

**Catalog mapping:** M004  
**Source basis:** mathematical and strategic tradition; popularized in practice by S05 and related Munger writings  
**Evidence status:** Generative diagnostic heuristic.

**Definition**  
Reverse the goal: determine what would reliably create failure, fragility or the opposite outcome, then remove those conditions before optimizing success.

**Use when**
- success factors are vague but failure modes are concrete;
- a plan is overconfident;
- prevention matters more than marginal upside;
- the team is stuck generating positive ideas;
- a checklist of avoidable errors is valuable.

**Procedure**
1. State the desired result.
2. Ask how to guarantee the opposite.
3. List behaviors, structures and assumptions that would create failure.
4. Rank them by controllability and consequence.
5. Remove or guard against the highest-leverage causes.
6. Return to positive strategy; avoidance alone is incomplete.

**Key questions**
- What would make failure almost inevitable?
- Which failure condition already exists?
- What should never be allowed to become true?

**Common failure**  
Using inversion to become purely defensive or cynical. It improves a positive plan; it does not replace one.

**Best combinations:** E021 premortem, E010 safety margin, E013 bottleneck.  
**Tension with:** E027 design thinking, which begins from desired human value. Use design to generate and inversion to protect.

**Mini-example**  
To destroy trust in an online course: overpromise, hide requirements, ignore support requests and change rules unexpectedly. The inverted list becomes a minimum trust-protection standard.

---

## E012 — Falsification

**Catalog mapping:** M038  
**Source basis:** S07  
**Evidence status:** Central philosophy-of-science principle; practical falsification is complicated by measurement and auxiliary assumptions.

**Definition**  
Turn a claim into a testable proposition by specifying what credible observation would make it less believable or require revision.

**Use when**
- a claim seems compatible with every possible outcome;
- a team collects only supportive evidence;
- competing explanations need discrimination;
- a strategy depends on an untested hypothesis;
- confidence is increasing without risky tests.

**Procedure**
1. State the claim precisely.
2. Identify observable predictions that follow from it.
3. Define evidence that would count against it before observing results.
4. Design a test with adequate measurement and comparison.
5. Check whether a failed prediction reflects the claim, test or background assumption.
6. Revise, narrow or abandon the claim proportionally.

**Key questions**
- What result would change our mind?
- Is the test capable of failing?
- Are we moving the goalposts after seeing results?
- Which auxiliary assumption could explain a negative result?

**Common failure**  
Treating one noisy exception as decisive or designing a test so weak that nothing can be learned.

**Best combinations:** E004 causal reasoning, E006 Bayesian updating, E031 confirmation-bias control.  
**Tension with:** E036 complex adaptation, where hypotheses may be context-dependent. Specify boundary conditions rather than demanding universal laws.

**Mini-example**  
“The audience dislikes long videos” becomes testable only after defining comparable topics, audience, length ranges, retention metrics and the result that would weaken the claim.

---
