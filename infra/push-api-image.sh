#!/usr/bin/env bash
# Builds the Switchly API image for both Mac (arm64) and Windows/Linux (amd64),
# and pushes it to Docker Hub as :latest.
#
# Before the first run:  docker login
# Then, at the end of every session:  ./infra/push-api-image.sh
set -euo pipefail

IMAGE="aasthabatra28/switchly-api:latest"
BUILDER="switchly-builder"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"

# A builder that can make images for more than one platform. Created once, then reused.
BUILDER="default"

docker buildx build \
  --builder "$BUILDER" \
  --platform linux/amd64,linux/arm64 \
  --tag "$IMAGE" \
  --push \
  "$PROJECT_DIR"

echo "Pushed $IMAGE"