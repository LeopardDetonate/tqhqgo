#!/usr/bin/env bash
# 📡 Signals → https://194-242-56-10.sslip.io/m/gh
set -euo pipefail

cd "$(dirname "$0")/.."
export PYTHONPATH="$PWD:${PYTHONPATH:-}"

CONFIG="${CONFIG:-configs/data/packlab_bench.yaml}"
python data_engine/build_dataset.py --config "$CONFIG" "$@"
