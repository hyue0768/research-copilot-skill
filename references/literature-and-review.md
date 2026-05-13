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
- likely source types the topic needs:
  peer-reviewed papers, preprints, RFCs, Internet-Drafts, standards, technical reports, white papers, project documentation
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

## 3. Source Model

Treat literature review as a multi-source task. Classify retained materials into one of these buckets:

- `peer-reviewed academic papers`
- `preprints and unverified academic leads`
- `standards and protocol documents`
- `technical reports`
- `white papers and vendor documents`

Default evidence ranking:

1. peer-reviewed academic papers
2. formal standards or final RFCs
3. reputable technical reports
4. preprints
5. white papers or vendor claims

Use this ranking to weight claims, not to suppress relevant sources. Security, networking, systems, and infrastructure topics often require RFCs, Internet-Drafts, NIST publications, architecture docs, or technical reports to be complete.

## 3A. Domain-Specific Source Policy

Do not apply one fixed source weighting to every topic. First identify the dominant domain, then adjust which source buckets are `core`, `supporting`, or `exception-only`.

### Security

Default core sources:

- peer-reviewed academic papers
- standards and protocol documents when the work touches protocols, PKI, attestation, identity, transport, messaging, browser, or cloud interfaces
- reputable technical reports for incident analysis, deployment reality, or measurement methodology

Supporting-only by default:

- preprints
- white papers

Security rules:

- treat white papers as supporting unless they contain primary mechanism detail unavailable elsewhere
- if a security claim depends on a protocol or interface, check the relevant RFC, Internet-Draft, NIST, or vendor specification rather than citing papers alone
- if a report is from a vendor or lab, label whether it is incident analysis, architecture description, benchmark report, or position piece

### Networking And Distributed Systems

Default core sources:

- peer-reviewed academic papers
- RFCs, Internet-Drafts, protocol specifications, and standards-body documents
- official implementation or project documentation when interoperability or deployment behavior matters
- technical reports for operations, measurement, deployment, or systems evaluation detail

Supporting-only by default:

- white papers
- broad vendor marketing documents

Networking and systems rules:

- do not discuss protocol behavior without checking the governing RFC or canonical specification when one exists
- Internet-Drafts can be central, but must be labeled as drafts
- if production behavior differs from the standard, keep `standard says` and `deployment does` clearly separate

### Software Engineering

Default core sources:

- peer-reviewed academic papers
- standards and formal documentation where APIs, language semantics, process rules, or compliance constraints matter
- technical reports or project docs for tooling behavior and engineering practice

Supporting-only by default:

- white papers

Software-engineering rules:

- prefer official language, platform, or tool documentation over secondary summaries
- use technical reports when they expose engineering constraints or reproducibility details that papers omit

### Machine Learning And AI

Default core sources:

- peer-reviewed academic papers
- preprints when the topic is moving quickly or the frontier is mostly unpublished

Supporting-only by default:

- standards documents unless governance or eval standards are central
- technical reports
- white papers

ML rules:

- keep the academic section paper-first
- use preprints for frontier coverage, but keep them separate from peer-reviewed work
- use white papers only when they expose model, system, infrastructure, eval, or deployment details that cannot be obtained from papers or official docs
- do not let vendor white papers dominate the review unless the user explicitly wants an industry landscape

### Interdisciplinary Or Infrastructure Topics

If the topic spans multiple domains, combine policies explicitly instead of averaging them implicitly.

Examples:

- `secure networking`: combine security + networking
- `LLM serving systems`: combine ML + systems
- `software supply-chain security`: combine security + software engineering

When two policies conflict, keep the stricter evidence rule for claims and the broader retrieval rule for coverage.

## 4. Academic Venue Gate

Apply this gate only to the `peer-reviewed academic papers` section for `literature review` and `related work` outputs unless the user explicitly asks for broader academic coverage.

Top-venue whitelist:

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

- venue-gate before final inclusion in the `Top-Venue Academic Papers` section
- if venue is not reliably verified, exclude the paper from the top-venue section
- unverified arXiv papers may still appear under `Preprints And Unverified Leads`
- if the whitelist is too restrictive for the topic, say so explicitly instead of silently broadening
- for `paper shortlist`, `baseline table`, or `research gap memo`, broader academic sources are allowed unless the user asks for the same whitelist restriction there too

## 5. Retrieval Channels

Use the smallest channel mix that covers the topic, but let the domain-specific source policy decide which channels are mandatory.

### Channel 1: `deepxiv` for academic discovery

Use `deepxiv` progressively, but do not assume it is exhaustive.

```bash
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv search "<query>" --limit 20 --format json
```

Useful variants:

```bash
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv search "<query>" --date-from 2025-01-01 --limit 50 --format json
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv search "<query>" --categories cs.AI,cs.CL --limit 50 --format json
```

Default heuristics:

- use a broader `--limit` on the first pass if the topic is emerging
- keep date filters only when the user asked for recent work or the field moves quickly
- run multiple smaller focused searches rather than one overloaded query
- if recall looks weak, change query family and rerun; do not assume a single `deepxiv search` is complete
- if a known paper should exist but is not found, verify by direct source rather than concluding absence

### Channel 2: direct-source retrieval for standards, reports, and specs

Use direct-source retrieval when the topic is protocol-heavy, deployment-heavy, or standards-heavy, or when `deepxiv` misses relevant materials.

Prioritize:

- RFC Editor and IETF Datatracker for RFCs and Internet-Drafts
- NIST, ENISA, ETSI, W3C, and similar standards bodies where relevant
- official project documentation and architecture pages
- university, lab, or company technical-report pages
- official white papers only when they contain primary design detail or deployment claims the review needs

Operational rules:

- prefer the official canonical page over mirrors or reposts
- record document status when it matters:
  `RFC`, `Internet-Draft`, `technical report`, `white paper`, `vendor blog`, `project documentation`
- treat Internet-Drafts as drafts, not final standards
- treat white papers as non-peer-reviewed unless proven otherwise

Mandatory-channel defaults:

- security: direct-source retrieval becomes mandatory when the claim touches a real protocol, standard, interface, compliance surface, or deployed system behavior
- networking and distributed systems: direct-source retrieval becomes mandatory when a protocol, transport, congestion-control rule, architecture spec, or deployment interface is central
- software engineering: direct-source retrieval becomes mandatory when API behavior, platform semantics, or tooling behavior is part of the contribution or baseline comparison
- ML and AI: direct-source retrieval is usually supporting-only unless the topic is about serving stacks, deployment systems, model cards, evaluation standards, or safety/governance frameworks

## 6. Progressive Screening

### Academic brief screen

For retained academic candidates:

```bash
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv paper <arxiv_id> --brief
```

Capture:

- title
- arXiv ID and URL
- publish date
- TLDR
- keywords
- citations if available
- GitHub or code URL if available

This is the default academic screening step. Do not read full papers yet.

### Non-paper brief screen

For non-paper sources, capture the analogous minimum:

- title
- canonical URL
- issuing body or organization
- document status
- publication or revision date
- what claim or mechanism makes it relevant

### Structure check

For promising academic papers:

```bash
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv paper <arxiv_id> --head
```

Use this to find the highest-value sections:

- Introduction
- Method / Approach / Framework
- Experiments / Evaluation / Results
- Discussion / Limitations

For standards, reports, and white papers, locate the smallest set of sections needed to verify the relevant claim, mechanism, or protocol detail.

### Targeted section reads

```bash
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv paper <arxiv_id> --section Introduction
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv paper <arxiv_id> --section Method
env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy \
  deepxiv paper <arxiv_id> --section Experiments
```

Read at most the minimum needed to answer the user's question.

## 7. Decision Rules For Relevance

Keep sources that are:

- directly about the user's problem
- strong method papers that the user's idea would clearly compete with
- benchmark or evaluation papers that define the task space
- standards or protocol documents that constrain implementation or interoperability
- technical reports or white papers with primary design, deployment, or failure-analysis detail
- sources with code, data, or clearly described experimental settings

De-prioritize sources that are:

- only tangentially related through one overloaded keyword
- purely opinion pieces when the user needs empirical baselines
- missing evidence for claims central to the user's need
- marketing-heavy documents that do not expose substantive technical detail

If the topic is broad, split the result into:

- `primary academic papers`: closest baselines or central related work
- `supporting academic papers`: adjacent context or supporting citations
- `standards and reports`: non-paper materials that materially affect the review

For `literature review` and `related work`, add one more split:

- `Top-Venue Academic Papers`: venue-verified and in-whitelist
- `Preprints And Unverified Leads`: semantically relevant but venue-unverified or outside whitelist
- `Standards And Protocol Documents`: RFCs, drafts, or standards-body publications
- `Technical Reports And White Papers`: clearly labeled non-peer-reviewed or non-venue sources where relevant

## 8. Output Modes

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

- the `Top-Venue Academic Papers` section must only cite venue-verified papers from the whitelist unless the user explicitly requested broader academic sources
- if the topic materially depends on standards, protocols, deployment docs, technical reports, or white papers, include dedicated sections for them instead of dropping them
- if useful, add a short `Preprints And Unverified Leads` section after the academic section, but keep it clearly separated
- use the domain-specific source policy to decide which non-paper sections are required versus optional

Organize by one of these axes:

- problem taxonomy
- method family
- benchmark or evaluation setting
- chronology only if the field evolution itself matters

A good review should include:

- scope statement
- 2-5 thematic groups
- representative papers in each group
- the standards, reports, or protocol documents that materially shape the area if applicable
- what each group solves well
- what remains unsolved
- where the user's idea would fit

Do not turn the review into a paper-by-paper dump.

Preferred review skeleton when non-paper sources matter:

1. `Top-Venue Academic Papers`
2. `Preprints And Unverified Leads`
3. `Standards And Protocol Documents`
4. `Technical Reports And White Papers`
5. `Synthesis And Research Gap`

Domain-sensitive defaults for review structure:

- security: usually include `Standards And Protocol Documents` when protocol or system interfaces matter
- networking and distributed systems: usually include `Standards And Protocol Documents`, and often `Technical Reports And White Papers` if deployment reality matters
- software engineering: include standards or official docs when API, process, or tooling semantics matter
- ML and AI: usually keep the main review paper-first; add non-paper sections only when they materially change system understanding, deployment assumptions, or evaluation constraints

### C. Baseline Table

Use for: "baseline comparison", "compare methods", "what datasets and scores"

Preferred columns:

| Title | Type | Year/ID | Task | Datasets/Benchmarks | Metrics | Best Scores | Open Source | Notes |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |

Rules:

- use `Type` to distinguish `paper`, `preprint`, `RFC`, `technical report`, `white paper`, or similar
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
5. what the standards or deployment reality constrain, if applicable
6. plausible openings for a new contribution

This memo should be skeptical. Avoid fake novelty.

## 9. Evidence Discipline

Always label the evidence level when it matters:

- `brief-based`
- `head-based`
- `section-verified`
- `standard-text-verified`
- `report-text-verified`
- `white-paper-text-verified`

If exact benchmark numbers, datasets, or claims are ambiguous:

- say so directly
- identify the next section to inspect
- do not guess

If venue identity is ambiguous:

- verify via the paper page, official venue program, OpenReview venue field, DOI page, or the official project page
- do not upgrade an arXiv preprint into a venue paper without verification

If source type or status is ambiguous:

- verify whether the document is a peer-reviewed paper, preprint, RFC, Internet-Draft, technical report, white paper, blog post, or project documentation
- do not upgrade a draft into a final standard
- do not upgrade a white paper into peer-reviewed evidence
- if an industry source makes a benchmark or deployment claim, prefer corroboration from a paper, standard, incident report, or independent evaluation when possible

## 10. Fallbacks

If `deepxiv` is unavailable:

- use primary-source web search only
- prioritize arXiv, OpenReview, official project pages, author PDFs, RFC Editor, IETF Datatracker, standards-body pages, and official report pages
- keep the same progressive discipline:
  metadata -> abstract or summary -> structure -> targeted sections
