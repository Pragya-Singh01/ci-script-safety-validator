#!/bin/bash
set -e
shopt -s nullglob
LOG_FILE="ci/ci.log"
echo "CI: Starting script validation" | tee -a "$LOG_FILE"

for script in scripts/*.sh; do
  echo "CI: Checking $script" | tee -a "$LOG_FILE"
  bash -n "$script"
  grep -qE "rm -rf /|:(){:|fork bomb" "$script" && { echo "CI: Dangerous pattern found in $script" | tee -a "$LOG_FILE"; exit 1; }
  [ -x "$script" ] || { echo "CI: $script is not executable" | tee -a "$LOG_FILE"; exit 1; }
  echo "CI: Script validation PASSED" | tee -a "$LOG_FILE"
done

