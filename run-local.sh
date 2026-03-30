#!/usr/bin/env bash

# run-local.sh: Build and run Todo List Spring Boot application locally.
# Usage: ./run-local.sh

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

# Build project
echo "[run-local] Building project..."
"$MVN_CMD" clean package

# Start application
echo "[run-local] Starting Spring Boot application..."
"$MVN_CMD" spring-boot:run
