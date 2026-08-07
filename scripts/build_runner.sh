#!/usr/bin/env bash
# Runs build_runner to (re)generate Isar collection code.
# Usage: ./scripts/build_runner.sh
set -e
echo "Running build_runner for Smart Cricket Scorer..."
flutter pub run build_runner build --delete-conflicting-outputs
