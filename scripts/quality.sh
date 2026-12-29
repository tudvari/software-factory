#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT="$ROOT_DIR/quality-report.txt"

cd "$ROOT_DIR"
: >"$REPORT"

echo "Software Factory quality check" | tee -a "$REPORT"
echo "Revision: $(git rev-parse --verify HEAD 2>/dev/null || echo unknown)" | tee -a "$REPORT"

fail=0

for file in $(find . -type f -name "*.sh" -not -path "./.git/*"); do
  if ! bash -n "$file"; then
    echo "FAIL: shell syntax: $file" | tee -a "$REPORT"
    fail=1
  fi
done

required_files=(
  "docs/architecture.md"
  "docs/implementation-plan.md"
  "docs/operations.md"
  ".github/ISSUE_TEMPLATE/work-item.yml"
  ".github/PULL_REQUEST_TEMPLATE.md"
)

for file in "${required_files[@]}"; do
  if [[ ! -s "$file" ]]; then
    echo "FAIL: required file missing or empty: $file" | tee -a "$REPORT"
    fail=1
  fi
done

if find . -type f -not -path "./.git/*" -size +1M -print | grep -q .; then
  echo "FAIL: files larger than 1 MiB are present" | tee -a "$REPORT"
  fail=1
fi

if (( fail == 0)); then
  echo "PASS: repository quality checks" | tee -a "$REPORT"
  exit 0
fi

echo "FAIL: repository quality checks" | tee -a "$REPORT"
exit 1
