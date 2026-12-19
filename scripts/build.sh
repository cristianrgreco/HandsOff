#!/usr/bin/env bash
set -euo pipefail

config="${1:-}"
if [[ -z "$config" ]]; then
  echo "Usage: $(basename "$0") DEBUG|RELEASE [BUILD_SETTING=value ...]" >&2
  exit 1
fi
shift

config_upper="$(printf '%s' "$config" | tr '[:lower:]' '[:upper:]')"
case "$config_upper" in
  DEBUG)
    configuration="Debug"
    destination="platform=macOS"
    ;;
  RELEASE)
    configuration="Release"
    # A generic destination builds for both Apple Silicon and Intel.
    destination="generic/platform=macOS"
    ;;
  *)
    echo "Invalid configuration: $config. Use DEBUG or RELEASE." >&2
    exit 1
    ;;
esac

xcodebuild \
  -project HandsOff.xcodeproj \
  -scheme HandsOff \
  -configuration "$configuration" \
  -destination "$destination" \
  -derivedDataPath .build \
  "$@" \
  build
