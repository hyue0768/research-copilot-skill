# Literature And Review Workflow

Load this reference when the user wants literature search, semantic paper discovery, related work, baseline extraction, or a literature review.

## 1. Normalize The Research Intent

Turn the user's free-form description into search facets before issuing any search.

Extract:

- core problem or task
- object or modality:
  text, vision, multimodal, graph, systems, security, biology, etc.
- method family:
  retrieval, RL, diffusion, pruning, alignment, MCTS, memory, agent planning, etc.
- constraints:
  efficient, robust, low-resource, online, interpretable, privacy-preserving, real-time
- evaluation target:
  benchmark, dataset family, metric, latency, cost, robustness, safety
- application setting:
  medical QA, code generation, embodied agents, recommender systems, theorem proving, etc.
- synonyms, aliases, adjacent terminology

Do not search only the surface wording from the user. Build a semantic search space first.

## 2. Generate Query Families

Start with 4-8 query variants. A strong first pass usually includes:

1. exact problem phrasing
2. paraphrased problem phrasing
3. method + problem
4. constraint + problem
5. benchmark or dataset + problem
6. broader parent topic
7. narrower subtopic
8. adjacent field terminology

Example for a user asking about "LLM agents that remember long-horizon tasks without huge context windows":

- `agent memory long-horizon tasks`
- `long-term memory for LLM agents`
- `memory-augmented agents context efficiency`
- `agentic memory benchmark`
- `episodic memory language agents`
- `retrieval memory planning agents`

If the first pass is noisy, refine by:

- adding the modality or benchmark
- splitting one broad query into multiple narrower ones
- separating method-search from task-search
- adding a date range

## 3. Prefer Progressive Retrieval

Use `deepxiv` progressively.

## 3A. Venue Gate For Literature Reviews

Apply this gate for `literature review` and `related work` outputs unless the user explicitly asks for broader coverage.

Main-review whitelist:

- IEEE S&P
- ACM CCS
- USENIX Security
- ISOC NDSS
- RAID
- NeurIPS
- ICLR
- WWW
- USENIX NSDI
- ACM SOSP
- ACM SIGCOMM
- SIGOPS ATC / USENIX ATC
- ACM ICSE
- ESORICS

Treat these aliases as equivalent during verification:

- `IEEE S&P`, `IEEE Symposium on Security and Privacy`, `Oakland`
- `ACM CCS`, `CCS`, `Computer and Communications Security`
- `USENIX Security`, `USENIX Security Symposium`
- `ISOC NDSS`, `NDSS`, `Network and Distributed System Security Symposium`
- `RAID`, `International Symposium on Research in Attacks, Intrusions and Defenses`
- `NeurIPS`, `NIPS`, `Conference on Neural Information Processing Systems`
- `ICLR`, `International Conference on Learning Representations`
- `WWW`, `The Web Conference`, `International World Wide Web Conference`
- `USENIX NSDI`, `NSDI`, `Networked Systems Design and Implementation`
- `ACM SOSP`, `SOSP`, `Symposium on Operating Systems Principles`
- `ACM SIGCOMM`, `SIGCOMM`, `Conference of the ACM Special Interest Group on Data Communication`
- `SIGOPS ATC`, `USENIX ATC`, `USENIX Annual Technical Conference`
- `ACM ICSE`, `ICSE`, `International Conference on Software Engineering`
- `ESORICS`, `European Symposium on Research in Computer Security`

Operational rules:

- venue-gate before final inclusion in the main literature review
- if venue is not reliably verified, exclude the paper from the main review
- unverified arXiv preprints may be listed separately as `unverified leads` only when useful
- if the whitelist becomes too restrictive for the user's domain, say so explicitly instead of silently broadening
- for `paper shortlist`, `baseline table`, or `research gap memo`, broader sources are allowed unless the user asks for the same whitelist restriction there too

### Search

```bash
deepxiv search "<query>" --limit 20 --format json
```

Useful variants:

```bash
deepxiv search "<query>" --date-from 2025-01-01 --limit 50 --format json
deepxiv search "<query>" --categories cs.AI,cs.CL --limit 50 --format json
```

Default heuristics:

- use a broader `--limit` on the first pass if the topic is emerging
- keep date filters only when the user asked for recent work or the field moves quickly
- run multiple smaller focused searches rather than one overloaded query

### Brief Screen

For retained candidates:

```bash
deepxiv paper <arxiv_id> --brief
```

Capture:

- title
- arXiv ID and URL
- publish date
- TLDR
- keywords
- citations if available
- GitHub/code URL if available

This is the default screening step. Do not read full papers yet.

### Structure Check

For promising papers:

```bash
deepxiv paper <arxiv_id> --head
```

Use this to find the highest-value sections:

- Introduction
- Method / Approach / Framework
- Experiments / Evaluation / Results
- Discussion / Limitations

### Targeted Section Reads

```bash
deepxiv paper <arxiv_id> --section Introduction
deepxiv paper <arxiv_id> --section Method
deepxiv paper <arxiv_id> --section Experiments
```

Read at most the minimum needed to answer the user's question.

## 4. Decision Rules For Relevance

Keep papers that are:

- directly about the user's problem
- strong method papers that the user's idea would clearly compete with
- benchmark or evaluation papers that define the task space
- papers with code, data, or clearly described experimental settings

De-prioritize papers that are:

- only tangentially related through one overloaded keyword
- purely opinion pieces when the user needs empirical baselines
- missing evidence for claims central to the user's need

If the topic is broad, split the result into:

- `primary papers`: closest baselines or central related work
- `secondary papers`: adjacent context or supporting citations

For `literature review` and `related work`, add one more split:

- `main review papers`: venue-verified and in-whitelist
- `unverified leads`: semantically relevant but venue-unverified or outside whitelist

## 5. Output Modes

Choose the output that best matches the request.

### A. Ranked Paper Shortlist

Use for: "find me papers", "what should I read first", "give me a few relevant papers"

Per paper, include:

- what it is about
- why it is relevant
- whether relevance is brief-only or section-verified
- whether it deserves deeper reading

### B. Literature Review

Use for: "literature review", "related work", "write a related-work review"

Source rule:

- the main review must only cite venue-verified papers from the whitelist unless the user explicitly requested broader sources
- if useful, add a short `Unverified Or Out-Of-Scope Leads` section after the main review, but keep it clearly separated

Organize by one of these axes:

- problem taxonomy
- method family
- benchmark/evaluation setting
- chronology only if the field evolution itself matters

A good review should include:

- scope statement
- 2-5 thematic groups
- representative papers in each group
- what each group solves well
- what remains unsolved
- where the user's idea would fit

Do not turn the review into a paper-by-paper dump.

### C. Baseline Table

Use for: "baseline comparison", "compare methods", "what datasets and scores"

Preferred columns:

| Title | Year/ID | Task | Datasets/Benchmarks | Metrics | Best Scores | Open Source | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- |

Rules:

- mark scores as `Not clearly stated` if not verified
- mark open-source status conservatively
- note when comparisons are not apples-to-apples

### D. Research Gap Memo

Use for: "what is missing in this area", "where is the gap", "where does my idea fit"

Structure:

1. current clusters of work
2. what assumptions they share
3. what bottlenecks repeat
4. where evaluation is weak
5. plausible openings for a new contribution

This memo should be skeptical. Avoid fake novelty.

## 6. Evidence Discipline

Always label the evidence level when it matters:

- `brief-based`
- `head-based`
- `section-verified`

If exact benchmark numbers, datasets, or claims are ambiguous:

- say so directly
- identify the next section to inspect
- do not guess

If venue identity is ambiguous:

- verify via the paper page, official venue program, OpenReview venue field, DOI page, or the official project page
- do not upgrade an arXiv preprint into a venue paper without verification

## 7. Fallbacks

If `deepxiv` is unavailable:

- use primary-source web search only
- prioritize arXiv, OpenReview, official project pages, and author PDFs
- keep the same progressive discipline:
  metadata -> abstract -> structure -> targeted sections
