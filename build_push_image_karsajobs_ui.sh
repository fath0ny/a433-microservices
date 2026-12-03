#!/bin/bash
set -euo pipefail

REGISTRY="ghcr.io"
OWNER="$(echo "${GITHUB_ACTOR:-fath0ny}" | tr '[:upper:]' '[:lower:]')"
IMAGE="${REGISTRY}/${OWNER}/karsajobs-ui"
TAG="${TAG:-$(git rev-parse --short HEAD)}"

# 1. Build image frontend, dengan backend endpoint sebagai build-arg
docker build \
  --build-arg VUE_APP_BACKEND="${VUE_APP_BACKEND:-/api}" \
  -t "${IMAGE}:${TAG}" -t "${IMAGE}:latest" .

# 2. Login ke GHCR
echo "${GITHUB_TOKEN}" | docker login "${REGISTRY}" -u "${OWNER}" --password-stdin

# 3. Push kedua tag
docker push "${IMAGE}:${TAG}"
docker push "${IMAGE}:latest"