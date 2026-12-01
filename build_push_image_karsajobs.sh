#!/bin/bash
set -euo pipefail

REGISTRY="ghcr.io"
OWNER="${GITHUB_ACTOR:-fath0ny}"
IMAGE="${REGISTRY}/${OWNER}/karsajobs"
TAG="${TAG:-$(git rev-parse --short HEAD)}"

docker build -t "${IMAGE}:${TAG}" -t "${IMAGE}:latest" .
echo "${GITHUB_TOKEN}" | docker login "${REGISTRY}" -u "${OWNER}" --password-stdin
docker push "${IMAGE}:${TAG}"
docker push "${IMAGE}:latest"