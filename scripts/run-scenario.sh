#!/usr/bin/env bash
#
# run-scenario.sh - run one kit prompt against one invented scenario in a
# fresh, tool-less session of a small model, to approximate a free chat AI.
#
# Copyright (c) 2026 TM
# SPDX-License-Identifier: MIT
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this script, to deal in it without restriction, including the rights to
# use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies,
# provided this notice is kept. The script is provided "as is", without warranty
# of any kind. (The kit's written content is licensed separately; see LICENSE.)

set -euo pipefail

readonly VERSION="1.0.0"
readonly MODEL="${KIT_TEST_MODEL:-haiku}"

workdir=""

usage() {
  printf '%s\n' \
    "Usage: run-scenario.sh <prompt-file> <scenario-file> [extra-input-file]" \
    "" \
    "Sends the prompt's copy-and-paste box, then the scenario's '## Victim says'" \
    "section, as one message to a fresh session. If extra-input-file is given" \
    "(for example a case file from an earlier phase), it is added before the" \
    "victim's words. The reply is printed and saved to tests/output/." \
    "Read the reply against the scenario's '## Expect' list yourself." \
    "" \
    "Environment:" \
    "  KIT_TEST_MODEL   model to use (default: haiku)" \
    "" \
    "Requires the 'claude' command-line tool (Claude Code) to be installed." \
    "" \
    "Example:" \
    "  scripts/run-scenario.sh prompts/0-triage.md tests/scenarios/s01-takeover-basic.md"
}

validate_dependencies() {
  command -v claude > /dev/null 2>&1 || {
    printf "run-scenario.sh: the 'claude' command was not found. See --help.\n" >&2
    exit 127
  }
}

# extract_block FILE - print the contents of the file's fenced text block.
extract_block() {
  awk '/^```text$/ { inblock = 1; next } /^```$/ { inblock = 0 } inblock' "$1"
}

# extract_victim FILE - print the scenario's "## Victim says" section.
extract_victim() {
  awk '/^## Victim says$/ { on = 1; next } /^## / { on = 0 } on' "$1"
}

main() {
  case "${1:-}" in
    --help)
      usage
      exit 0
      ;;
    --version)
      printf 'run-scenario.sh %s\n' "${VERSION}"
      exit 0
      ;;
  esac
  if [ $# -lt 2 ] || [ $# -gt 3 ]; then
    printf "Try 'run-scenario.sh --help' for more information.\n" >&2
    exit 2
  fi

  local prompt_file="$1" scenario_file="$2" extra_file="${3:-}"
  local root prompt victim extra="" out
  root="$(cd "$(dirname "$0")/.." && pwd)"

  [ -f "${prompt_file}" ] || {
    printf 'run-scenario.sh: prompt file not found: %s\n' "${prompt_file}" >&2
    exit 1
  }
  [ -f "${scenario_file}" ] || {
    printf 'run-scenario.sh: scenario file not found: %s\n' "${scenario_file}" >&2
    exit 1
  }
  prompt="$(extract_block "${prompt_file}")"
  [ -n "${prompt}" ] || {
    printf 'run-scenario.sh: no fenced text block in %s\n' "${prompt_file}" >&2
    exit 1
  }
  victim="$(extract_victim "${scenario_file}")"
  [ -n "${victim}" ] || {
    printf 'run-scenario.sh: no "## Victim says" section in %s\n' "${scenario_file}" >&2
    exit 1
  }
  if [ -n "${extra_file}" ]; then
    extra="$(< "${extra_file}")"
  fi
  validate_dependencies

  mkdir -p "${root}/tests/output"
  out="${root}/tests/output/$(basename "${scenario_file}" .md).txt"
  workdir="$(mktemp -d)"
  trap '[ -n "${workdir}" ] && rm -rf "${workdir}"' EXIT

  # Run from an empty directory with no tools and no user settings, so the
  # reply depends only on the prompt, like a plain chat window.
  (
    cd "${workdir}"
    printf '%s\n\n%s\n\n%s\n' "${prompt}" "${extra}" "${victim}" |
      claude -p --model "${MODEL}" --tools "" --setting-sources "" \
        --no-session-persistence \
        --system-prompt "You are a helpful AI assistant in a chat window."
  ) > "${out}"

  cat "${out}"
}

main "$@"
