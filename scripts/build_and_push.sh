#!/usr/bin/env bash
set -euo pipefail
# Build docker image and push to Docker Hub (replace USER)
IMAGE_NAME=yourdockerhubusername/webapp:latest

echo "Building image..."
docker build -t ${IMAGE_NAME} ./app

echo "Tag and push..."
docker push ${IMAGE_NAME}

echo "Done. Update ansible/deploy.yml variable docker_image to ${IMAGE_NAME}"
