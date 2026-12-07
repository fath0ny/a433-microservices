#!/bin/bash
# =============================================================
# build_push_image.sh
# Script untuk build image Docker order-service lalu push ke
# GitHub Container Registry (GHCR).
#
# Variabel lingkungan yang dipakai (opsional):
#   GITHUB_ACTOR -> owner/username image (default: fath0ny)
#   GITHUB_TOKEN -> token untuk login ke ghcr.io
#   TAG          -> tag image (default: short commit hash)
# =============================================================

# Hentikan script bila ada perintah gagal (-e), variabel belum
# di-set (-u), atau salah satu perintah dalam pipeline gagal (pipefail)
set -euo pipefail

# Registry tujuan penyimpanan image
REGISTRY="ghcr.io"

# Ambil username dari GITHUB_ACTOR (fallback "fath0ny"), lalu
# ubah ke huruf kecil karena nama image di GHCR harus lowercase
OWNER="$(echo "${GITHUB_ACTOR:-fath0ny}" | tr '[:upper:]' '[:lower:]')"

# Nama image lengkap: ghcr.io/<owner>/order-service
IMAGE="${REGISTRY}/${OWNER}/order-service"

# Tag image: gunakan $TAG bila di-set, jika tidak pakai short
# commit hash agar setiap image bisa dilacak ke commit asalnya
TAG="${TAG:-$(git rev-parse --short HEAD)}"

# Build image dari Dockerfile di direktori saat ini, dengan dua tag:
# versi commit hash dan "latest"
docker build -t "${IMAGE}:${TAG}" -t "${IMAGE}:latest" .

# Login ke GHCR memakai GITHUB_TOKEN. Password dikirim lewat stdin
# (--password-stdin) supaya tidak terekspos di daftar proses
echo "${GITHUB_TOKEN}" | docker login "${REGISTRY}" -u "${OWNER}" --password-stdin

# Push tag versi commit (immutable, berguna untuk audit/rollback)
docker push "${IMAGE}:${TAG}"

# Push tag "latest" (selalu menunjuk ke build terbaru)
docker push "${IMAGE}:latest"