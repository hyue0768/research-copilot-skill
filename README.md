# Research Copilot Skill

`research-copilot` is a Codex skill for academic research workflows:

- semantic paper discovery from a research idea
- literature review and related-work drafting
- baseline, dataset, metric, and score extraction
- research-gap mapping
- venue-fit assessment
- reviewer-style pre-submission checks

It is designed for progressive retrieval and evidence discipline. For literature reviews and related-work outputs, the default policy restricts the main review to venue-verified papers from this whitelist unless the user explicitly asks for broader coverage:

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

## Repository Layout

- `SKILL.md`: skill entry point and trigger metadata
- `agents/openai.yaml`: UI metadata
- `references/literature-and-review.md`: literature review workflow
- `references/venue-and-review.md`: venue-fit and pre-submission workflow
- `scripts/install.sh`: installer for Codex skill directories

## Requirements

- Codex with skill loading enabled
- Optional but recommended: `deepxiv` CLI for paper discovery and progressive paper reading

To install `deepxiv`:

```bash
pipx install deepxiv-sdk
```

## Install

### One-line install from GitHub

```bash
git clone https://github.com/hyue0768/research-copilot-skill.git && cd research-copilot-skill && bash scripts/install.sh
```

### One-line install from a local clone

Clone the repository, then run:

```bash
bash scripts/install.sh
```

This installs the skill to:

- `${CODEX_HOME}/skills/research-copilot` if `CODEX_HOME` is set
- otherwise `~/.codex/skills/research-copilot`

### Install to a custom Codex home

```bash
CODEX_HOME=/path/to/codex-home bash scripts/install.sh
```

### Reinstall or overwrite

```bash
bash scripts/install.sh --force
```

## Verify Installation

Check that these files exist after installation:

- `~/.codex/skills/research-copilot/SKILL.md`
- `~/.codex/skills/research-copilot/agents/openai.yaml`

If your Codex session was already running before install, restart the session so the new skill can be discovered.

## Usage

Call the skill explicitly:

```text
Use $research-copilot to find related papers for this idea.
Use $research-copilot to write a related-work review.
Use $research-copilot to compare baselines, datasets, and metrics.
Use $research-copilot to assess venue fit for this draft.
```

Typical tasks:

- paper shortlist
- literature review
- baseline comparison table
- research gap memo
- venue-fit memo
- reviewer-style pre-submission report

## Notes

- Main literature reviews are venue-gated by default.
- If a paper's venue cannot be verified reliably, it should not enter the main review.
- `paper shortlist`, `baseline table`, and `research gap memo` may use broader sources unless the user asks for the same venue restriction there too.
