#!/usr/bin/env bash

# test-local.sh: Run unit/integration tests and API smoke test script.
# Usage: ./test-local.sh

set -euo pipefail

if [[ ! -f "./pom.xml" ]]; then
  echo "Error: run this script from the project root directory containing pom.xml."
  exit 1
fi

# Use Maven wrapper when available.
if [[ -x "./mvnw" ]]; then
  MVN_CMD="./mvnw"
else
  MVN_CMD="mvn"
fi

# Run unit tests
echo "[test-local] Running Maven tests..."
"$MVN_CMD" test

# Run postman test script if available
echo "[test-local] Running test-api.sh script..."
chmod +x ./test-api.sh
./test-api.sh
