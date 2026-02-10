#!/bin/bash
# docker_cleanup.sh
# Stop, remove containers & images, and prune Docker system
# Usage: ./docker_cleanup.sh <image_name:tag>



if [ -z "$1" ]; then
    echo "Usage: $0 <image_name:tag>"
    exit 1
fi

IMAGE="$1"

echo "Cleaning up Docker containers and images for: $IMAGE"
echo "---------------------------------------------"

# Stop running containers using this image
CONTAINERS=$(docker ps -q --filter ancestor="$IMAGE")
if [ -n "$CONTAINERS" ]; then
    echo "Stopping running containers..."
    docker stop $CONTAINERS
else
    echo "No running containers to stop."
fi

# Remove all containers (stopped or running) using this image
CONTAINERS_ALL=$(docker ps -aq --filter ancestor="$IMAGE")
if [ -n "$CONTAINERS_ALL" ]; then
    echo "Removing containers..."
    docker rm $CONTAINERS_ALL
else
    echo "No containers to remove."
fi

# Remove the image
IMAGE_ID=$(docker images -q "$IMAGE")
if [ -n "$IMAGE_ID" ]; then
    echo "Removing image $IMAGE..."
    docker rmi -f "$IMAGE_ID"
else
    echo "No image found to remove."
fi

# Optional: prune system to free space
echo "Pruning unused Docker objects..."
docker system prune -f --volumes

echo "Cleanup completed!"
