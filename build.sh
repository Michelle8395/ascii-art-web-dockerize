#!/bin/bash
# build.sh
# Build Docker image for ascii-art-web

TAG="ascii-art-web"

echo "Building Docker image:$TAG..."
docker build -t "$TAG" .

echo "Build completed."
