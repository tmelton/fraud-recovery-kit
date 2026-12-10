#!/usr/bin/env bash
#
# check-kit.sh - structural checks for the Fraud Recovery Kit.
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
readonly MAX_WORDS=1600
readonly LABELS="ROLE RULES START STEPS FINISH"
readonly MARK_START="=== CASE FILE START ==="
readonly MARK_END="=== CASE FILE END ==="

failures=0

#pragma mark *** Helpers ***

usage() {
  printf '%s\n' \
    "Usage: check-kit.sh [--help] [--version]" \
    "" \
    "Run from anywhere; checks the kit this script lives in." \
    "Prints one line per problem as 'FAIL <file>: <reason>'." \
    "Exit status: 0 if every check passes, 1 otherwise." \
    "" \
    "Example:" \
    "  bash scripts/check-kit.sh"
}

# fail FILE REASON - record one failure.
fail() {
  printf 'FAIL %s: %s\n' "$1" "$2"
  failures=$((failures + 1))
}

# prompt_files - print the prompt files that exist, one per line.
prompt_files() {
  local f
  for f in prompts/[0-9]-*.md prompts/helper-device-dig.md; do
    [ -f "${f}" ] && printf '%s\n' "${f}"
  done
  return 0
}

# extract_block FILE - print the contents of the file's fenced text block(s).
extract_block() {
  awk '/^```text$/ { inblock = 1; next } /^```$/ { inblock = 0 } inblock' "$1"
}

#pragma mark *** Checks ***

check_required_files() {
  local f
  for f in README.md FIRST-HOUR.md SOURCES.md LICENSE \
    prompts/_shared-rules.md prompts/0-triage.md prompts/1a-bank.md \
    prompts/1b-payment-services.md prompts/1c-email.md \
    prompts/1d-check-accounts.md prompts/1e-contact-companies.md \
    prompts/1f-passwords.md \
    prompts/2a-emails.md prompts/2b-account-screenshots.md \
    prompts/2c-statements.md prompts/2d-timeline.md \
    prompts/3a-device-check.md prompts/3b-device-look.md \
    prompts/3c-device-reset.md prompts/4a-summary.md prompts/4b-police.md \
    prompts/4c-ftc-identity-theft.md prompts/4d-ftc-fraud.md prompts/4e-ic3.md \
    prompts/4f-credit-bureaus.md prompts/4g-send-numbers.md \
    prompts/5-follow-up.md prompts/helper-device-dig.md \
    templates/case-file.md templates/call-log.md templates/evidence-list.md \
    templates/incident-summary.md skill/SKILL.md \
    scripts/check-kit.sh scripts/run-scenario.sh; do
    [ -f "${f}" ] || fail "${f}" "required file is missing"
  done
}

check_prompt_sections() {
  local f count label line last
  while read -r f; do
    count="$(grep -c '^```text$' "${f}" || true)"
    if [ "${count}" != "1" ]; then
      fail "${f}" "expected exactly one fenced text block, found ${count}"
      continue
    fi
    last=0
    for label in ${LABELS}; do
      line="$(extract_block "${f}" | grep -n -x "${label}" | head -1 | cut -d: -f1 || true)"
      if [ -z "${line}" ]; then
        fail "${f}" "section label ${label} is missing"
      elif [ "${line}" -le "${last}" ]; then
        fail "${f}" "section label ${label} is out of order"
      else
        last="${line}"
      fi
    done
  done < <(prompt_files)
}

check_shared_rules() {
  local f rule
  [ -f prompts/_shared-rules.md ] || return 0
  while read -r f; do
    while IFS= read -r rule; do
      [ -n "${rule}" ] || continue
      extract_block "${f}" | grep -q -x -F -e "${rule}" ||
        fail "${f}" "shared rule missing or altered: ${rule}"
    done < prompts/_shared-rules.md
  done < <(prompt_files)
}

check_case_file_markers() {
  local f n heading
  while read -r f; do
    extract_block "${f}" | grep -q -F -e "${MARK_START}" || fail "${f}" "case file START marker missing"
    extract_block "${f}" | grep -q -F -e "${MARK_END}" || fail "${f}" "case file END marker missing"
  done < <(prompt_files)

  f=templates/case-file.md
  [ -f "${f}" ] || return 0
  grep -q -x -F -e "${MARK_START}" "${f}" || fail "${f}" "case file START marker missing"
  grep -q -x -F -e "${MARK_END}" "${f}" || fail "${f}" "case file END marker missing"
  n=0
  while IFS= read -r heading; do
    n=$((n + 1))
    grep -q -x -F -e "${n}. ${heading}" "${f}" || fail "${f}" "heading missing: ${n}. ${heading}"
  done << 'EOF'
SUMMARY
INCIDENT TYPE AND SAFE DEVICE
TIMELINE
ACCOUNTS AFFECTED
CALL LOG
EVIDENCE HELD
EVIDENCE TO COLLECT
REPORTS FILED
CORRECTIONS
OPEN ITEMS AND FOLLOW-UP DATES
PHASE STATUS
EOF
}

check_word_count() {
  local f words
  while read -r f; do
    words="$(extract_block "${f}" | wc -w | tr -d ' ')"
    [ "${words}" -le "${MAX_WORDS}" ] || fail "${f}" "prompt is ${words} words, limit ${MAX_WORDS}"
  done < <(prompt_files)
}

check_urls() {
  local hit f url
  while IFS= read -r hit; do
    f="${hit%%:*}"
    url="${hit#*:}"
    url="$(printf '%s' "${url}" | sed -e 's/[.,;:]*$//')"
    if [ ! -f SOURCES.md ] || ! grep -q -F -e "${url}" SOURCES.md; then
      fail "${f}" "URL not listed in SOURCES.md: ${url}"
    fi
  done < <(grep -r -o -E 'https?://[^] )>"`*]+' --include='*.md' \
    --exclude=SOURCES.md --exclude-dir=.git --exclude-dir=.superpowers \
    --exclude-dir=output . | sed -e 's|^\./||' || true)
}

check_no_sensitive_asks() {
  local f hit
  while read -r f; do
    while IFS= read -r hit; do
      [ -n "${hit}" ] || continue
      fail "${f}" "may ask for sensitive data: ${hit}"
    done < <(extract_block "${f}" |
      grep -i -E 'full (account|card) number|your (ssn|social security number)|your password' |
      grep -i -v -E 'never|do not|don.t|check (it |them )?for|look for' || true)
  done < <(prompt_files)
}

#pragma mark *** Main ***

main() {
  case "${1:-}" in
    --help)
      usage
      exit 0
      ;;
    --version)
      printf 'check-kit.sh %s\n' "${VERSION}"
      exit 0
      ;;
    "") ;;
    *)
      printf "Unknown option: %s\nTry 'check-kit.sh --help' for more information.\n" "$1" >&2
      exit 2
      ;;
  esac

  cd "$(dirname "$0")/.."

  check_required_files
  check_prompt_sections
  check_shared_rules
  check_case_file_markers
  check_word_count
  check_urls
  check_no_sensitive_asks

  if [ "${failures}" -gt 0 ]; then
    printf '%s problem(s) found.\n' "${failures}"
    exit 1
  fi
  printf 'All checks passed.\n'
}

main "$@"
