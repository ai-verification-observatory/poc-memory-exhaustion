#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
case "${1:-help}" in
  build) cargo build --release; bash scripts/build_cuda.sh ;;
  run) exec python3 scripts/h100_project.py run "${2:?Usage: bash scripts/h100.sh run 1m|64m|1g|10g}" ;;
  summary) exec python3 scripts/h100_project.py summary "${2:?Missing results directory}" ;;
  *) echo 'Usage: bash scripts/h100.sh build | run 1m|64m|1g|10g | summary RESULTS_DIRECTORY'; exit 2 ;;
esac
