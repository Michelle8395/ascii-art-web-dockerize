#!/bin/bash
# delete.sh
# Remove container and image for ascii-art-web

CONTAINER_NAME="ascii-art-web"
IMAGE_NAME="ascii-art-web"

# Stop and remove container if exists
if [ "$(docker ps -aq -f name=$CONTAINER_NAME)" ]; then
    echo "Removing container $CONTAINER_NAME..."
    docker rm -f "$CONTAINER_NAME"
else
    echo "No container to remove."
fi

# Remove image
if [ "$(docker images -q $IMAGE_NAME)" ]; then
    echo "Removing image $IMAGE_NAME..."
    docker rmi -f "$IMAGE_NAME"
else
    echo "No image to remove."
fi

echo "Cleanup completed."
