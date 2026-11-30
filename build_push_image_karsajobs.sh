#!/bin/bash

# 1. Build Docker image f
docker build -t ghcr.io/fath0ny/karsajobs:latest .

# 2. Login ke GitHub Packages (GHCR)
echo $GITHUB_TOKEN | docker login ghcr.io -u fath0ny --password-stdin

# 3. Push image backend
docker push ghcr.io/fath0ny/karsajobs:latest