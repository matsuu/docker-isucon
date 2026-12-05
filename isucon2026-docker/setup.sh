#!/bin/bash
set -euo pipefail

if [[ ! -d upstream/.git ]]; then
  git clone --depth=1 https://github.com/isucon/isucon2026.git upstream
fi

cp compose.bench.yaml upstream/compose.bench.yaml

# Generate the development data using the same Go version as the official app.
docker run --rm \
  -v "$(pwd)/upstream:/src" \
  -w /src \
  golang:1.26.5-alpine \
  go -C webapp/datagen run .
