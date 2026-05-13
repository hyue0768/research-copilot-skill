---
name: research-copilot
description: 'End-to-end research copilot for semantic literature search, literature review, baseline mapping, idea evaluation, venue-fit assessment, and pre-submission paper review. Use when the user wants to find papers from a research idea rather than exact keywords, survey a topic, build related work, compare baselines, datasets, or metrics, assess whether an idea or draft fits a target venue, or run a reviewer-style quality check. For literature review tasks, separate peer-reviewed papers, preprints, technical reports, white papers, and standards documents instead of merging them into one bucket. Triggers on: "find papers for this idea", "semantic paper search", "literature review", "related work", "baseline comparison", "survey this topic", "venue fit", "which conference fits this paper", "does this meet conference requirements", "pre-submission check", "review my paper", "RFC review", "technical report review", "white paper review".'
---

# Research Copilot

Use this skill when the user is doing academic research and the task is any mix of:

- turning a raw research idea into paper-search queries
- finding related work by semantics, not only exact keywords
- building a literature review or related-work outline
- incorporating standards, RFCs, technical reports, and white papers when they matter
- extracting baselines, datasets, metrics, and reported scores
- evaluating whether an idea or draft meets a venue's bar
- running a reviewer-style pre-submission check

This skill consolidates the existing research and DeepXiv workflows into one entry point.

## Quick Start

Collect only the inputs needed for the current task:

- the user's research idea, problem statement, or draft paragraph
- target domain, venue, or date range if provided
- desired output:
  `paper list`, `literature review`, `baseline table`, `research gap memo`, `idea evaluation`, `venue-fit review`, or `pre-submission review`
- constraints:
  recency, open-source preference, benchmark focus, theoretical vs empirical focus

Default source policy for `literature review` and `related work` outputs:

- treat the review as a multi-source synthesis, not a papers-only list
- keep `peer-reviewed academic papers` separate from `preprints`, `technical reports`, `white papers`, and `standards or protocol documents`
- choose source weights by domain instead of applying one fixed weighting to every topic
- unless the user explicitly asks for broader academic coverage, keep the `peer-reviewed academic papers` section restricted to this venue whitelist:
  IEEE S&P, ACM CCS, USENIX Security, ISOC NDSS, RAID, NeurIPS, ICLR, WWW, USENIX NSDI, ACM SOSP, ACM SIGCOMM, SIGOPS ATC / USENIX ATC, ACM ICSE, ESORICS
- if a paper's venue cannot be verified from a reliable source, do not include it in the top-venue academic section; place it in `preprints and unverified leads` if still relevant
- when standards, RFCs, Internet-Drafts, technical reports, or white papers are central to the topic, include them in their own clearly labeled sections rather than excluding them
- default domain policy:
  security, networking, distributed systems, and infrastructure topics usually require standards, RFCs, protocol docs, deployment reports, and technical reports;
  ML-centric topics usually prioritize peer-reviewed papers and preprints, while white papers stay supporting-only unless they contain unique primary system detail

Then choose the mode:

1. **Semantic literature search / literature review / baseline extraction**
   Read [references/literature-and-review.md](references/literature-and-review.md).
2. **Idea evaluation / venue fit / pre-submission review**
   Read [references/venue-and-review.md](references/venue-and-review.md).
3. **Mixed task**
   Load both references, but still work progressively: retrieve first, inspect second, judge last.

## Core Working Rules

1. Start from the user's research meaning, not from a single literal keyword.
2. Expand the search into multiple query families:
   problem-centric, method-centric, benchmark-centric, broader, narrower, and synonym/paraphrase variants.
3. Prefer progressive reading:
   search -> brief -> head -> targeted section reads.
4. Distinguish clearly between:
   `verified from paper text`, `inferred from metadata/brief`, and `suggested next step`.
5. Separate source types instead of collapsing everything into `papers`: peer-reviewed papers, preprints, standards, technical reports, and white papers have different evidentiary weight.
6. Adapt source weighting to the domain: what counts as core evidence in networking or protocol work is not the same as what counts as core evidence in ML.
7. Never fabricate citations, benchmark scores, dataset usage, venue requirements, standard status, or deployment claims.
8. For `literature review` and `related work`, apply venue gating only to the `peer-reviewed academic papers` section unless the user requested broader academic sources.
9. If exact conference requirements, deadlines, formatting rules, or author instructions matter, verify them from the official venue page before concluding.
10. If using AI to help with writing, never present generated references as factual unless they were verified manually.

## Preferred Tools

- Prefer the local `deepxiv` CLI for open-access academic discovery and paper inspection.
- In this environment, call `deepxiv` with a no-proxy wrapper by default rather than relying on ambient proxy settings:
  `env -u http_proxy -u https_proxy -u HTTP_PROXY -u HTTPS_PROXY -u ALL_PROXY -u all_proxy -u ftp_proxy deepxiv ...`
- Do not modify global or session environment variables to achieve this; scope proxy bypass to the individual `deepxiv` command invocation.
- Use direct-source retrieval for materials that `deepxiv` does not reliably cover, especially RFCs, Internet-Drafts, NIST documents, project specs, technical reports, and white papers.
- Use section-level reads whenever possible to avoid loading full papers unnecessarily.
- If `deepxiv` is unavailable or insufficient, fall back to primary sources such as arXiv, OpenReview, official project pages, official venue websites, RFC Editor, IETF Datatracker, NIST pages, and vendor or lab technical-report pages.

## Output Expectations

For literature-facing tasks, produce one of these concrete outputs:

- a ranked paper shortlist
- a markdown literature review
- a baseline comparison table
- a research gap memo

For multi-source literature reviews, prefer explicit source sections such as:

- `Top-Venue Academic Papers`
- `Preprints And Unverified Leads`
- `Standards And Protocol Documents`
- `Technical Reports And White Papers`

For evaluation-facing tasks, produce one of these:

- an idea verdict with risks and upgrade paths
- a venue-fit memo
- a reviewer-style pre-submission report with findings first

Always make the output decision explicit and keep the structure easy to scan.
