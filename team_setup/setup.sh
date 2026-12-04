#!/usr/bin/env bash
set -e

cd "$(dirname "$0")/.."

conda env create -f environment-mac.yml

conda run -n lerobot python -m pip install -e ".[core_scripts,feetech,training]"

conda run -n lerobot python -m pip check

echo "LeRobot setup complete!"
echo "Run: conda activate lerobot"
