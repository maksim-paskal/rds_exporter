#!/usr/bin/env bash
# Build multi-arch (amd64/arm64) docker image and push it to
# paskalmaksim/percona-rds-exporter:<short-hash>
set -euo pipefail

cd "$(dirname "$0")"

IMAGE="${IMAGE:-paskalmaksim/percona-rds-exporter}"
TAG="${TAG:-$(git rev-parse --short HEAD)}"
PLATFORMS="${PLATFORMS:-linux/amd64,linux/arm64}"

echo ">> building docker image ${IMAGE}:${TAG} for ${PLATFORMS}"

docker buildx build \
  --platform "${PLATFORMS}" \
  --pull \
  --push \
  -t "${IMAGE}:${TAG}" \
  .
