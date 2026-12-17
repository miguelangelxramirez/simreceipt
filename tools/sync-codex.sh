#!/bin/bash
# The Codex plugin lives in ./codex and needs its own copy of the skill. Run after editing skills/.
set -euo pipefail
cd "$(dirname "$0")/.."
rm -rf codex/skills/simreceipt
mkdir -p codex/skills
cp -R skills/simreceipt codex/skills/simreceipt
echo "codex/skills/simreceipt synced"
