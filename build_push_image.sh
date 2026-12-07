#!/bin/bash
# Script build & push image shipping-service ke GitHub Container Registry (GHCR).
# Dapat dijalankan di GitHub Actions (memakai GITHUB_ACTOR & GITHUB_TOKEN)
# maupun secara lokal.

# Hentikan script jika ada perintah gagal, variabel kosong, atau pipe error
set -euo pipefail

# Registry tujuan image
REGISTRY="ghcr.io"

# Owner/namespace image; di CI diambil dari GITHUB_ACTOR, fallback ke username lokal
OWNER="$(echo "${GITHUB_ACTOR:-fath0ny}" | tr '[:upper:]' '[:lower:]')"

# Nama image lengkap di registry
IMAGE="${REGISTRY}/${OWNER}/shipping-service"

# Tag image: pakai env TAG jika diisi, jika tidak pakai short commit SHA
TAG="${TAG:-$(git rev-parse --short HEAD)}"

# Build image dengan dua tag: versi commit dan latest
docker build -t "${IMAGE}:${TAG}" -t "${IMAGE}:latest" .

# Login ke GHCR memakai GITHUB_TOKEN (umumnya dijalankan di CI)
echo "${GITHUB_TOKEN}" | docker login "${REGISTRY}" -u "${OWNER}" --password-stdin

# Push kedua tag image ke registry
docker push "${IMAGE}:${TAG}"
docker push "${IMAGE}:latest"
