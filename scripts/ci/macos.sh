#!/bin/bash
# macOS: the checks of the macos job in .github/workflows/ci.yml.
set -euo pipefail
swift --version
swift test
swift build -c release
python3 scripts/check-contract.py
python3 scripts/check-contract.py --self-test
python3 scripts/generate-preset-geometries.py --check
python3 scripts/check-public-content.py --history
python3 scripts/check-api-reference.py --self-test
swift run --package-path Examples/ReadDocument ReadDocument Tests/SwiftDocumentsTests/Fixtures/minimal.docx
python3 docs/reference/symbol-font-fallback/generate.py --check
