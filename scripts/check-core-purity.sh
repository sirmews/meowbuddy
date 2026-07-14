#!/bin/bash
# scripts/check-core-purity.sh
#
# Core pre-build purity check. Wired into project.yml as a preBuildScripts phase,
# so it fails the Xcode build on every local build if Core/ imports a forbidden
# UI/media framework. This mirrors the ast-grep rule but runs in the build
# pipeline itself, undisable in-source.
#
# Usage: check-core-purity.sh <core-directory>
set -euo pipefail

CORE_DIR="${1:?usage: check-core-purity.sh <core-directory>}"

if [ ! -d "$CORE_DIR" ]; then
  echo "check-core-purity: '$CORE_DIR' not found - skipping (no Core yet)"
  exit 0
fi

FORBIDDEN_PATTERN='^[[:space:]]*(import|@_exported import)[[:space:]]+(AppKit|SpriteKit|AVFoundation|UIKit|SwiftUI|WebKit|ScreenCaptureKit|CoreGraphics|CoreAnimation)\b'

# Use grep -R for recursive search. Exit non-zero on any match.
violations=$(grep -RInE "$FORBIDDEN_PATTERN" "$CORE_DIR" --include='*.swift' || true)

if [ -n "$violations" ]; then
  echo "FAIL: Core purity violation - Core/ must not import UI/media frameworks:"
  echo "$violations" | sed 's/^/   /'
  echo ""
  echo "Core is the pure, testable brain. Move UI to Rendering/ or App/, audio to Audio/."
  echo "(This check is in project.yml preBuildScripts; it cannot be disabled in-source.)"
  exit 1
fi

echo "OK: Core purity check passed."
exit 0
