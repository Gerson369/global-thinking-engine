# Explanation and Diagnostic Structure III

Version: 6.0.0

This file contains Expert Core cards E079–E084. Load it only when one of these cards is selected. Apply the procedure internally; do not paste the card into the user response.

## E079 — Feynman-style mechanistic explanation

**Catalog mapping:** M010  
**Source basis:** S86  
**Evidence status:** Explanatory practice inspired by scientific pedagogy; clarity is diagnostic but not proof.

**Definition**  
Explain a claim in plain language as a sequence of mechanisms, examples and boundary conditions, then use gaps in the explanation to locate missing understanding.

**Use when**
- jargon masks uncertainty;
- a team cannot align on how a process works;
- the user wants to learn a model;
- a causal claim needs an intelligible mechanism;

**Do not use as**
- oversimplification that removes the decisive variable;
- a performance of simplicity without testing;
- replacement for quantitative or domain evidence;

**Procedure**
1. State the claim without specialist labels.
2. Name the entities and causal steps involved.
3. Use one concrete example and one counterexample.
4. Mark every step that relies on an assumption.
5. Recheck against the technical source or data.
6. Refine until simple, accurate and bounded.

**Key questions**
- What physically or behaviorally happens next?
- Which word is carrying unexplained complexity?
- Where would the explanation fail?

**Common failure**  
Producing a memorable analogy that predicts nothing and hides uncertainty.

**Best combinations:** E094 causal mechanism, E073 definition control, E030 cognitive load.  
**Tension with:** E076 parsimony. A clear explanation may still need complexity when the mechanism is genuinely complex.

**Mini-example**  
Rather than say “the algorithm suppressed reach,” explain distribution tests, early viewer response, audience matching and uncertainty.

**Update signal**  
Revise when the explanation cannot generate a correct prediction or accommodate a counterexample.

---

## E080 — MECE decomposition with overlap control

**Catalog mapping:** M011  
**Source basis:** S87  
**Evidence status:** Practice framework for analytical completeness; real systems often violate strict exclusivity.

**Definition**  
Partition a problem into categories that minimize overlap and cover the decision-relevant space, while explicitly handling interactions and residual cases.

**Use when**
- analysis is repetitive or missing major branches;
- responsibilities or datasets overlap;
- a decision requires a complete comparison;
- complexity must be organized for communication;

**Do not use as**
- forcing reality into artificial boxes;
- treating neatness as causal truth;
- expanding categories beyond decision relevance;

**Procedure**
1. Define the parent question and decision purpose.
2. Choose one consistent partition principle per level.
3. Check overlaps and assign rules for ambiguous cases.
4. Check completeness using a residual “other/interaction” test.
5. Stop decomposing when leaves are answerable and actionable.
6. Recombine interactions before concluding.

**Key questions**
- Are two branches answering the same question?
- What case fits nowhere?
- Which cross-branch interaction could dominate?

**Common failure**  
Creating an elegant taxonomy that omits feedback between categories.

**Best combinations:** E081 issue trees, E073 definitions, E002 systems thinking.  
**Tension with:** E036 emergence. Use MECE for inquiry management, not as a claim that the system is separable.

**Mini-example**  
Revenue is decomposed by price, volume and mix—not by overlapping labels such as marketing, customers and growth.

**Update signal**  
Redesign the partition when residuals or interactions repeatedly drive results.

---

## E081 — Issue-tree hypothesis decomposition

**Catalog mapping:** M012  
**Source basis:** S87  
**Evidence status:** Practice-grounded problem-solving structure; quality depends on the root question and testable leaves.

**Definition**  
Break the governing question into mutually useful subquestions whose answers collectively determine the conclusion, prioritized by decision impact.

**Use when**
- a broad problem has many possible causes;
- research effort must be prioritized;
- a team needs ownership of subquestions;
- analysis risks becoming a data dump;

**Do not use as**
- a substitute for causal structure;
- a fixed tree before evidence;
- decomposition below the level of decision usefulness;

**Procedure**
1. Write the answerable root question.
2. Choose a decomposition logic: causal, mathematical, process, stakeholder or option.
3. Create branches that jointly resolve the root.
4. Turn leaves into hypotheses with evidence tests.
5. Prioritize by impact, uncertainty and cost to test.
6. Update the tree as evidence changes the frame.

**Key questions**
- If every leaf were answered, would the root be resolved?
- Which branch could flip the decision?
- What evidence would close this branch?

**Common failure**  
Starting with the wrong root question and producing a precise answer to an irrelevant problem.

**Best combinations:** E080 MECE, E024 sensitivity, E025 minimum viable experiment.  
**Tension with:** E091 Cynefin. In complex settings, trees organize probes but cannot pre-specify all causal paths.

**Mini-example**  
“Why are renewals down?” splits into eligible base, customer outcome, perceived value, timing, offer and operational friction.

**Update signal**  
Prune or restructure branches when evidence shows dependence, irrelevance or a different root problem.

---

## E082 — Five Whys with branching causes

**Catalog mapping:** M014  
**Source basis:** S72  
**Evidence status:** Lean diagnostic heuristic; useful for tracing process causes but weak when treated as a single linear truth.

**Definition**  
Iteratively ask why an observed failure occurred, branching when necessary, until reaching controllable system conditions rather than blame or labels.

**Use when**
- a recurring operational defect has a visible event chain;
- frontline symptoms obscure upstream process conditions;
- the team needs a fast preliminary diagnosis;
- corrective action must move beyond individual error;

**Do not use as**
- proof of a unique root cause;
- analysis of complex adaptive outcomes with many interactions;
- stopping at “people were careless”;

**Procedure**
1. Describe the event precisely.
2. Ask why using evidence, not speculation.
3. Branch when multiple sufficient or contributing causes exist.
4. Continue until reaching process, design, information or governance conditions.
5. Verify the chain against records and counterexamples.
6. Assign corrective action and monitor recurrence.

**Key questions**
- What evidence supports this why?
- Would removing this condition prevent recurrence?
- Are we stopping because the next cause is politically uncomfortable?

**Common failure**  
Following one convenient chain and ignoring parallel causes or latent conditions.

**Best combinations:** E083 fishbone, E084 symptom vs generator, E111 Swiss cheese.  
**Tension with:** E092 complex adaptive systems. Use safe probes rather than forcing a linear chain when adaptation dominates.

**Mini-example**  
Late delivery traces from missed dispatch to batch release, approval timing and an incentive that rewards local utilization.

**Update signal**  
Revise when the proposed cause is removed but failures persist.

---

## E083 — Ishikawa cause-space exploration

**Catalog mapping:** M015  
**Source basis:** S88  
**Evidence status:** Quality-management discovery tool; it generates hypotheses and does not establish causality.

**Definition**  
Systematically explore potential causes across relevant categories before testing which conditions actually produce the observed effect.

**Use when**
- the cause space is broad or politically narrow;
- teams jump to one favored explanation;
- a process failure spans people, methods, equipment or environment;
- evidence collection needs a structured plan;

**Do not use as**
- a vote on the true cause;
- equal weighting of every brainstormed branch;
- a replacement for causal tests;

**Procedure**
1. Define the effect with time, place and measure.
2. Choose domain-relevant cause categories.
3. Generate causes and subcauses with frontline input.
4. Mark evidence, uncertainty and controllability for each.
5. Prioritize hypotheses by plausibility, impact and test cost.
6. Test, update and remove unsupported branches.

**Key questions**
- Which category have we ignored?
- What observation would distinguish these causes?
- Which cause is supported versus merely imaginable?

**Common failure**  
Presenting a full fishbone diagram as if completeness were proof.

**Best combinations:** E081 issue tree, E096 confounder check, E025 experiments.  
**Tension with:** E013 constraint focus. Explore broadly first, then concentrate on the limiting cause.

**Mini-example**  
Course drop-off hypotheses are organized by learner context, content, platform, coaching, timing and measurement before testing.

**Update signal**  
Promote, merge or delete branches as discriminating evidence arrives.

---

## E084 — Symptom, mechanism and recurrence generator

**Catalog mapping:** M016  
**Source basis:** S02, S06, S102  
**Evidence status:** Systems and causal diagnostic discipline; many recurring problems have interacting generators rather than one root.

**Definition**  
Separate visible symptoms from mechanisms and structural conditions that reproduce the problem across time or cases.

**Use when**
- fixes repeatedly relieve but do not prevent recurrence;
- the organization blames the latest event;
- multiple symptoms may share one generator;
- a local intervention may shift harm elsewhere;

**Do not use as**
- a promise that every problem has one root cause;
- ignoring immediate symptom containment;
- confusing an upstream factor with a controllable cause;

**Procedure**
1. Contain urgent harm without declaring the problem solved.
2. Describe the recurrence pattern across time and contexts.
3. Map mechanisms, feedback and latent conditions.
4. Identify necessary, sufficient and contributing factors.
5. Test whether changing a proposed generator reduces recurrence.
6. Add monitoring for substitution and new failure modes.

**Key questions**
- What keeps recreating this symptom?
- Would the issue return with different people?
- What structure makes this failure locally rational?

**Common failure**  
Calling the deepest-sounding factor the root without intervention evidence.

**Best combinations:** E004 causal reasoning, E002 systems, E082 Five Whys.  
**Tension with:** E013 bottleneck. The throughput constraint may be actionable even when it is not the deepest generator.

**Mini-example**  
Repeated missed deadlines are traced not only to planning errors but to overloaded WIP, incentive-driven scope additions and delayed feedback.

**Update signal**  
Change the diagnosis when recurrence does not decline after the proposed generator is modified.

---
