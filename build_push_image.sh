#!/bin/bash

# 1. Perintah untuk membuat Docker image dari Dockerfile yang tadi dibuat, dengan nama image item-app, dan memiliki tag v1.
docker build -t item-app:v1 .

# 2. Melihat daftar image di lokal.
docker images

# 3. Mengubah nama image agar sesuai dengan format Docker Hub
docker tag item-app:v1 fath0ny/item-app:v1

# 4. Login ke Docker Hub (atau GitHub Packages bila menerapkan saran keempat) via Terminal.
echo $PASSWORD_DOCKER_HUB | docker login -u fath0ny --password-stdin

# 5. Mengunggah image ke Docker Hub (atau GitHub Packages bila menerapkan saran keempat).
docker push fath0ny/item-app:v1