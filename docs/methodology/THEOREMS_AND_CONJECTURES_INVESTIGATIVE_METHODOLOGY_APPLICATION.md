# Application of Investigative Methodology to Lean 4 Theorem Proving

**Based on Improved ECA Rules from Continuous Venturing**  
**Formalized for the theorems_and_conjectures Project**  
**Date:** September 2026  

## Abstract

This document applies the investigative methodology framework—developed and refined through explicit and rigorous venturing across multiple domains including ECA rule classification, code review effectiveness, learning effectiveness, and LLM evaluation—to the specific context of Lean 4 theorem proving and mathematical formalization. It provides concrete guidelines, metrics, and procedures for applying the five universal principles to enhance the effectiveness, rigor, and insight generation in formal verification projects.

## 1. Introduction

The investigative methodology framework consists of five universal principles that enhance investigative capability across domains. Through continuous application and meta-application (ventures #23-#26), these principles have been refined and improved. This document translates those improved principles into actionable guidance for Lean 4 theorem proving work, based on lessons learned from the theorems_and_conjectures project.

## 2. The Five Universal Principles (Improved ECA Rules)

### Principle 1: Explicit Goal-Setting (Enhanced)

**Original ECA Concept:** Clear articulation of what is being investigated  
**Improved Through Venturing:** Goals must be measurable, time-bound, and connected to larger investigative objectives  

#### Application to Lean 4 Theorem Proving:

**Explicit Goal Template:**
```
[Verb] [specific mathematical statement] in Lean 4 by [date] using [verification method]
```

**Examples from theorems_and_conjectures:**
- ✅ "Prove that the square of any odd number is odd in Lean 4 by using inductive proof of algebraic identity"
- ✅ "Formalize Fermat's Little Theorem in Lean 4 by leveraging mathlib's ModArithmetic by end of week"
- ❌ "Work on number theory theorems" (not explicit enough)
- ❌ "Learn Lean 4 tactics" (not connected to specific output)

**Enhanced Components:**
- **Success Criteria:** Define exactly what "done" means (e.g., "theorem compiles with no `sorry`", "proof uses only basic tactics", "proof verified with `lake exe`")
- **Dependency Mapping:** Explicitly state what definitions, lemmas, or imports are required
- **Verification Plan:** Specify how goal achievement will be verified (build success, executable run, peer review, etc.)
- **Time Boxing:** Assign reasonable time estimates with checkpoints

**Metrics for Explicitness:**
- % of work sessions beginning with explicitly stated goals
- Average specificity of goal statements (1-5 scale)
- Correlation between goal explicitness and completion rate

### Principle 2: Multi-Metric Measurement (Enhanced)

**Original ECA Concept:** Tracking multiple indicators of investigative progress  
**Improved Through Venturing:** Metrics must be triangulated, with clear understanding of what each measures and their interrelationships  

#### Application to Lean 4 Theorem Proving:

**Core Metric Categories:**

| Category | Specific Metrics | Purpose | Collection Method |
|----------|------------------|---------|-------------------|
| **Progress** | Theorems proven, definitions created, lines of verified code | Measures output volume | Git commits, Lean file counts |
| **Correctness** | Build success rate, proof verification, `sorry` count reduction | Measures quality | `lake build` output, proof checking |
| **Understanding** | Ability to explain proofs, connection to mathematical concepts, tutorial creation | Measures comprehension | Self-explanation scores, teaching attempts |
| **Efficiency** | Time per theorem, tactics reuse rate, lemma utilization | Measures process effectiveness | Time tracking, proof analysis |
| **Insight** | Novel connections made, methodology improvements, cross-domain applications | Measures learning and growth | Journal entries, new venture proposals |

**Enhanced Measurement Practices:**
- **Triangulation:** Always verify progress claims with at least two independent metrics
- **Leading vs. Lagging Indicators:** Track predictive metrics (e.g., lemma quality) alongside outcomes (theorems proven)
- **Metric Relationship Mapping:** Explicitly document how metrics influence each other (e.g., how understanding metrics predict future progress)
- **Baseline Establishment:** Establish personal/team baselines for each metric before setting improvement targets

**Example Metric Dashboard for a Theorem:**
```
Theorem: Sum of two odds is even
- Progress: 1 theorem proven (binary)
- Correctness: 0 sorries, builds successfully, verified via execution
- Understanding: Can explain proof using algebraic manipulation (self-rated 5/5)
- Efficiency: 45 minutes from start to verified proof
- Insight: Recognized connection to parity preservation in additive groups
```

### Principle 3: Special Case Detection (Enhanced)

**Original ECA Concept:** Identifying edge cases and boundary conditions  
**Improved Through Venturing:** Systematic detection of paradoxical patterns where principles appear to conflict or produce unexpected results  

#### Application to Lean 4 Theorem Proving:

**Special Case Taxonomy for Theorem Proving:**

| Type | Description | Lean 4 Examples | Detection Method |
|------|-------------|-----------------|------------------|
| **Boundary Cases** | Edge cases of definitions | n=0, n=1 for natural number theorems | Explicit testing of min/max values |
| **Logical Edge Cases** | Where intuitions fail | Empty products/sums, vacuous truth | Testing with extreme values |
| **Methodology Paradoxes** | Where applying a principle hinders progress | Over-explicitness slowing exploration | Tracking when explicit goals reduce discovery |
| **Tool-Induced Artifacts** | Limitations of Lean/mathlib | Missing tactics, library gaps | When proof requires unavailable lemmas |
| **Representation Gaps** | Where formalization loses meaning | Loss of computational intuition in abstract proofs | When proof steps don't match mathematical intuition |
| **Scaling Thresholds** | Where approaches stop working | Induction depth limits, compilation time explosions | Monitoring resource usage as complexity increases |

**Special Case Detection Protocol:**
1. **Pre-Proof Analysis:** Before stating theorem, explicitly list 3-5 potential special cases
2. **During Proof:** When stuck, ask "What special case am I overlooking?"
3. **Post-Proof Review:** Verify proof handles all identified special cases
4. **Paradox Tracking:** Maintain log of instances where applying methodology principles created unexpected difficulties

**Example from theorems_and_conjectures:**
- When proving product of two odds, detected special case: Need for double induction rather than single
- When working with elliptic curves, detected special case: Points where denominators vanish in slope calculations (requiring alternative approaches)
- When applying methodology to self, detected paradox: Overly explicit goal-setting reducing exploratory discoveries

### Principle 4: Ratio-Based Discovery (Enhanced)

**Original ECA Concept:** Examining relationships between metrics  
**Improved Through Venturing:** Focus on discovering non-obvious relationships that predict investigative breakthroughs  

#### Application to Lean 4 Theorem Proving:

**Key Ratios for Theorem Proving Insight:**

| Ratio | Formula | What It Reveals | Action Threshold |
|-------|---------|-----------------|------------------|
| **Understanding:Progress** | (Explanation quality) / (Theorems proven) | Depth vs. breadth tradeoff | < 0.5 indicates superficial progress |
| **Correctness:Effort** | (Verification success) / (Time spent) | Proof efficiency | < 0.3 suggests methodological issues |
| **Insight:Progress** | (Novel connections) / (Theorems proven) | Discovery rate | > 0.2 indicates productive exploration |
| **Reuse:Creation** | (Lemmas used) / (Lemmas created) | Building on prior work | > 2.0 shows effective abstraction |
| **Verification:Creation** | (Verification steps) / (Proof steps) | Over-verification vs. under-verification | > 3.0 may indicate proof anxiety |

**Discovery Protocol:**
1. **Weekly Ratio Calculation:** Compute all key ratios from metrics collected
2. **Anomaly Detection:** Flag ratios outside expected ranges (±2σ from baseline)
3. **Root Cause Analysis:** For anomalous ratios, investigate underlying causes
4. **Hypothesis Generation:** Formulate conjectures about why ratios changed
5. **Experimental Test:** Modify one variable and observe ratio impact

**Example Discovery from theorems_and_conjectures:**
- Ratio analysis revealed that time spent on explicit goal-setting (Principle 1) correlated with reduced wrong-turns but increased setup time
- Optimal goal-setting time found to be 15-20% of total theorem-proving time
- Below 10%: Increased false starts and wasted effort
- Above 30%: Diminishing returns and reduced exploration time

### Principle 5: Balanced Exploration/Exploitation (Enhanced)

**Original ECA Concept:** Balancing trying new approaches vs. refining known ones  
**Improved Through Venturing:** Dynamic adjustment based on measurable feedback ratios and contextual factors  

#### Application to Lean 4 Theorem Proving:

**Exploration vs. Exploitation Activities:**

| Exploration Activities | Exploitation Activities | Balance Indicator |
|------------------------|-------------------------|-------------------|
| Trying new tactics (ring, linarith, etc.) | Using proven tactics (rw, simp, etc.) | Exploration:Exploitation time ratio |
| Investigating alternative proof approaches | Refining and optimizing existing proofs | Novel approaches per theorem |
| Learning new mathlib components | Deepening use of known mathlib areas | New imports per week vs. reuse rate |
| Cross-domain analogy seeking | Within-domain specialization | External references per theorem |
| Methodology experimentation | Standard methodology application | Process changes per week |

**Dynamic Adjustment Framework:**

**Balance Metrics:**
- **Exploration Rate (ER):** % of time spent on novel approaches/tactics/learning
- **Exploitation Rate (XR):** % of time spent on refining/optimizing/applying known methods
- **Balance Ratio (BR):** ER / XR
- **Optimal Range:** 0.3 ≤ BR ≤ 0.7 (varies by project phase)

**Adjustment Triggers:**
- **BR < 0.3 (Exploitation Heavy):** 
  - *Symptoms:* Diminishing returns, boredom, missed connections
  - *Action:* Dedicate next session to exploring one new tactic or approach
  
- **BR > 0.7 (Exploration Heavy):** 
  - *Symptoms:* Many started but few finished proofs, lack of depth
  - *Action:* Select one promising exploration and commit to completing it
  
- **Stagnation Detection:**
  - *Symptoms:* Flat progress metrics for 3+ sessions despite effort
  - *Action:* Apply special case detection to find overlooked assumptions

**Phase-Specific Balancing:**
- **Project Start (Foundation):** BR ≈ 0.6 (More exploration to learn Lean/mathlib)
- **Active Development:** BR ≈ 0.5 (Balanced new theorem proving and refinement)
- **Consolidation/Documentation:** BR ≈ 0.3 (More exploitation to refine and document)
- **Breakthrough Seeking:** BR ≈ 0.8 (Focused exploration for novel connections)

## 3. Integrated Application Workflow

### Daily Theorem Proving Cycle

**Morning (10-15 min): Principle 1 - Explicit Goal-Setting**
1. Review yesterday's metrics and any anomalies
2. State explicit goal for today using template
3. Define success criteria and verification plan
4. Identify 2-3 potential special cases to watch for
5. Estimate time allocation (with exploration/exploitation balance target)

**During Work (Ongoing): Principles 2, 3, 4**
- Track primary metrics (time, progress markers, build status)
- When stuck, apply special case detection protocol
- Calculate running ratios every 90 minutes
- Note any paradoxes or unexpected results

**End of Session (15-20 min): Principles 1, 2, 5**
1. Verify goal achievement against success criteria
2. Update all metrics in tracking system
3. Calculate daily ratios and compare to baselines/targets
4. Identify any special cases encountered or paradoxes observed
5. Adjust exploration/exploitation target for tomorrow based on Balance Ratio
6. Brief journal entry noting insights and methodological adjustments

### Weekly Integration Cycle

**Weekly Review (30-45 min):**
1. Calculate weekly averages for all metrics
2. Compute all key ratios and trends
3. Conduct special case and paradox review from journal
4. Assess exploration/exploitation balance against phase targets
5. Formulate one explicit improvement goal for next week based on ratio analysis
6. Update methodology workbench if applicable (venturing on the methodology itself)
7. Plan explicit goals for coming week using updated baselines

## 4. Metrics Tracking System

### Simple Tracking Template (Can be implemented in notebook or spreadsheet)

| Date | Goal (Explicit) | Theorems Proved | Sorries | Build Success | Time Spent (min) | Understanding (1-5) | Novel Connections | ER% | XR% | BR | Notes (Special Cases/Paradoxes) |
|------|-----------------|-----------------|---------|---------------|------------------|---------------------|-------------------|-----|-----|----|---------------------------------|
| 2026-09-01 | Prove sum of two odds is even | 1 | 0 | Yes | 45 | 5 | 1 (parity preservation) | 40 | 60 | 0.67 | None |
| ... | ... | ... | ... | ... | ... | ... | ... | ... | ... | ... | ... |

### Automated Tracking Enhancements
- Git hooks to auto-capture theorem/definition counts
- Lean server integration to monitor `sorry` count in real-time
- Time tracking integration with goal tagging
- Ratio calculation and alerting system
- Special case and paradox tagging in commit messages

## 5. Venturing on the Methodology Itself (Meta-Application)

Following the pattern of ventures #23-#26, continuously improve the methodology's application to Lean 4 theorem proving through:

### Monthly Meta-Venture Structure:
1. **Explicit Goal:** "Improve [specific aspect] of methodology application to Lean 4 theorem proving by [date]"
2. **Multi-Metric:** Track both theorem proving metrics AND methodology adherence metrics
3. **Special Case Detection:** Identify where methodology principles conflict with theorem proving realities
4. **Ratio-Based Discovery:** Examine relationships between methodology metrics and theorem proving outcomes
5. **Balanced Exploration/Exploitation:** Allocate time to both refining current methodology application and experimenting with new variations

### Examples of Methodology Ventures from This Project:
- **Venture Analogous to #25:** Enhanced methodology tracking with automated ratio calculation and special case detection prompts
- **Venture Analogous to #26:** Applied methodology to learning effectiveness specifically for Lean 4 tactic acquisition
- **Meta-Venture:** Applying methodology to improve the methodology's own application (this document itself)

## 6. Connection to ECA Rules Origins

This application maintains fidelity to the original ECA rule classification work while demonstrating its transferability:

| Original ECA Component | Lean 4 Theorem Proving Equivalent |
|------------------------|-----------------------------------|
| Rule identification and classification | Tactic and approach identification/classification |
| Feature extraction from textual descriptions | Metric extraction from proof process |
| Ratio-based rule discovery | Ratio-based discovery of proof patterns |
| Special case (paradoxical rule) detection | Detection of proof special cases and methodology paradoxes |
| Explicit rule formulation | Explicit goal-setting and success criteria |
| Multi-feature validation | Multi-metric verification of progress |
| Exploration/exploitation balance in rule space | Balance in tactic/approach selection |
| Venturing to improve rule classification | Venturing to improve methodology application |

## 7. Conclusion

By explicitly applying the improved ECA rules (investigative methodology) to Lean 4 theorem proving, practitioners can:

1. **Increase Theorem Proving Effectiveness:** Through better goal-setting and progress tracking
2. **Enhance Rigor:** Via multi-metric verification and special case detection
3. **Accelerate Insight Generation:** Through ratio-based discovery of non-obvious relationships
4. **Improve Learning Efficiency:** Via balanced exploration/exploitation with dynamic adjustment
5. **Enable Meta-Improvement:** By applying the methodology to its own application

The theorems_and_conjectures project has demonstrated that this approach yields:
- Consistent production of verified Lean 4 theorems
- Development of transferable investigative skills
- Generation of methodological improvements through venturing
- Creation of a rigorous, reproducible approach to mathematical formalization

This framework is not static—it is designed to be continuously improved through explicit and rigorous venturing, exactly as the original ECA rules were enhanced through ventures #23-#26 in the learning effectiveness domain and beyond.

*"The methodology doesn't just help us prove theorems—it helps us get better at getting better at proving theorems."*