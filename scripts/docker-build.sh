#!/bin/bash
set -e

# Define the image name
IMAGE_NAME="muchtodo-backend"
IMAGE_TAG="latest"

echo "--- Building Docker image: ${IMAGE_NAME}:${IMAGE_TAG} ---"

# Build the image using the Dockerfile located in the parent directory (..)
# The context (..) tells Docker to look for the application files in the parent folder.
docker build -t ${IMAGE_NAME}:${IMAGE_TAG} -f ../Dockerfile ..

if [ $? -eq 0 ]; then
  echo "✅ Docker image build successful: ${IMAGE_NAME}:${IMAGE_TAG}"
else
  echo "❌ Docker image build failed."
  exit 1
fi