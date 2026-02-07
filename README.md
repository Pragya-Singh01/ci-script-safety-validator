# CI Script Safety Validator

A minimal GitHub Actions CI pipeline that validates Linux Bash scripts before merge.

## What it checks
- Bash syntax errors
- Execute permissions
- Dangerous commands (e.g. rm -rf /)

## Why this exists
To show how CI acts as a safety gate for production automation.
