#!/usr/bin/env bash
set -euo pipefail
mkdir -p target
nvcc -O3 -std=c++17 -arch=sm_90 cuda/worker.cu -o target/h100-worker
