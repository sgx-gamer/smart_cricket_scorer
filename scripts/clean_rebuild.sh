#!/usr/bin/env bash
# Full clean rebuild: clears Flutter build cache, re-fetches packages,
# and regenerates Isar codegen output.
# Usage: ./scripts/clean_rebuild.sh
set -e
echo "Cleaning..."
flutter clean
echo "Fetching packages..."
flutter pub get
echo "Running codegen..."
flutter pub run build_runner build --delete-conflicting-outputs
echo "Done."
