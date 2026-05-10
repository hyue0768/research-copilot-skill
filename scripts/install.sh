#!/usr/bin/env bash
set -euo pipefail

SKILL_NAME="research-copilot"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_DIR="$(cd "${SCRIPT_DIR}/.." && pwd)"
CODEX_HOME_DIR="${CODEX_HOME:-$HOME/.codex}"
TARGET_DIR="${CODEX_HOME_DIR}/skills/${SKILL_NAME}"
FORCE=0

if [[ "${1:-}" == "--force" ]]; then
  FORCE=1
elif [[ "${1:-}" != "" ]]; then
  echo "Usage: bash scripts/install.sh [--force]" >&2
  exit 1
fi

mkdir -p "${CODEX_HOME_DIR}/skills"

if [[ -e "${TARGET_DIR}" && "${FORCE}" -ne 1 ]]; then
  echo "Target already exists: ${TARGET_DIR}" >&2
  echo "Re-run with --force to replace it." >&2
  exit 1
fi

rm -rf "${TARGET_DIR}"
mkdir -p "${TARGET_DIR}"

cp "${REPO_DIR}/SKILL.md" "${TARGET_DIR}/SKILL.md"
mkdir -p "${TARGET_DIR}/agents" "${TARGET_DIR}/references"
cp "${REPO_DIR}/agents/openai.yaml" "${TARGET_DIR}/agents/openai.yaml"
cp "${REPO_DIR}/references/literature-and-review.md" "${TARGET_DIR}/references/literature-and-review.md"
cp "${REPO_DIR}/references/venue-and-review.md" "${TARGET_DIR}/references/venue-and-review.md"

echo "Installed ${SKILL_NAME} to ${TARGET_DIR}"
