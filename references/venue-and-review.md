# Venue And Review Workflow

Load this reference when the user wants to evaluate an idea, judge venue fit, assess conference readiness, or run a reviewer-style self-check on a draft.

## 1. Idea Evaluation

Use this when the user has an idea but not yet a solid paper plan.

Collect:

- background and motivation
- core method or hypothesis
- expected gains
- available data, compute, engineering ability, and timeline

Evaluate in this order:

1. **Reviewer's first impression**
   Is this a new problem, a new method, or an incremental variant?
2. **5D value scan**
   Higher, Faster, Stronger, Cheaper, Broader
3. **Paradigm-shift potential**
   Does it challenge an assumption or only optimize an existing recipe?
4. **Feasibility**
   Compute, data, engineering, theory, reproducibility, timeline
5. **Fatal flaws**
   Name 1-2 likely deal-breakers and how to defend against them
6. **Verdict**
   `Strong Accept`, `Accept with Revisions`, or `Reject / Pivot`

A useful idea review should not only score the idea. It should explain how to raise the bar.

## 2. Venue-Fit Assessment

Use this when the user asks:

- "which conference fits this work"
- "does this meet a conference's requirements"
- "does this fit IEEE S&P/ACM CCS/USENIX SECURITY/ISOC NDSS"

Split the judgment into separate checks:

1. **Scope fit**
   Does the topic belong in the venue at all?
2. **Contribution fit**
   Is the claim type aligned with what that venue rewards:
   algorithmic novelty, systems insight, benchmark rigor, theory, security impact, etc.
3. **Evidence bar**
   Are experiments, ablations, baselines, user studies, proofs, or deployment evidence strong enough?
4. **Presentation bar**
   Is the story, figure quality, and framing at the venue's typical level?
5. **Risk memo**
   What would likely trigger borderline or reject reviews?

When exact rules matter, verify from the official venue site before concluding. This includes:

- CFP scope wording
- author instructions
- formatting/anonymity requirements
- artifact or reproducibility expectations
- submission dates

Do not rely on memory for venue policy details.

## 3. Pre-Submission Review

Default to a reviewer mindset. Findings come first.

Check:

1. **Novelty and contribution clarity**
   Can the core contribution be stated in one sentence?
2. **Story and structure**
   Background -> problem -> challenge -> solution -> contributions
3. **Technical soundness**
   formalization, algorithm detail, assumptions, proofs, complexity
4. **Experimental coverage**
   every major claim should have corresponding evidence
5. **Related work completeness**
   especially closest and strongest baselines
6. **Presentation quality**
   motivation figure, system overview, self-contained captions, writing clarity
7. **Common red flags**
   vague contribution, weak mechanism explanation, narrow experiments, missing strong baselines

Verdicts:

- `Strong Accept`
- `Minor Revisions`
- `Major Revisions`
- `Reject / Resubmit`

## 4. Output Templates

### A. Idea Evaluation Memo

Use:

- one paragraph for first impression
- one compact 5D table
- one feasibility/risk block
- one verdict block

### B. Venue-Fit Memo

Recommended structure:

1. scope fit
2. contribution fit
3. evidence gaps
4. likely reviewer objections
5. recommended venue order or `not ready`

### C. Pre-Submission Report

Findings first, ordered by severity.

For each finding, include:

- issue
- why it matters
- where it appears
- what evidence or revision is needed

Then include:

- open questions or assumptions
- overall verdict
- highest-leverage next fixes

## 5. Writing Discipline

- separate `not in scope` from `not strong enough`
- separate `promising idea` from `publishable now`
- do not over-reward incremental improvements without mechanism or evidence
- if the paper is benchmark-heavy, check fairness and coverage before praising results
- if the paper is systems-heavy, check reproducibility and workload realism
