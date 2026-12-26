#!/bin/bash
# Linux: the checks of the linux job in .github/workflows/ci.yml, on the oldest and newest supported Swift.
# image: swift:6.2-noble swift:6.4-noble
set -euo pipefail
apt-get -qq update
apt-get -qq install -y zlib1g-dev python3 >/dev/null
swift --version
swift test
swift build -c release
python3 scripts/check-contract.py
python3 scripts/check-contract.py --self-test
python3 scripts/generate-preset-geometries.py --check
python3 scripts/check-public-content.py --history
python3 scripts/check-api-reference.py --self-test
