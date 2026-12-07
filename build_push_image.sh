#!/bin/bash
set -euo pipefail

REGISTRY="ghcr.io"
OWNER="$(echo "${GITHUB_ACTOR:-fath0ny}" | tr '[:upper:]' '[:lower:]')"
IMAGE="${REGISTRY}/${OWNER}/shipping-service"
TAG="${TAG:-$(git rev-parse --short HEAD)}"

docker build -t "${IMAGE}:${TAG}" -t "${IMAGE}:latest" .

echo "${GITHUB_TOKEN}" | docker login "${REGISTRY}" -u "${OWNER}" --password-stdin

docker push "${IMAGE}:${TAG}"
docker push "${IMAGE}:latest"