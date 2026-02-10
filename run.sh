#!/bin/bash
# run.sh
# Run ascii-art-web container

IMAGE_NAME="ascii-art-web"
CONTAINER_NAME="ascii-art-web"
PORT="8080"

# Check if container is already running
if [ "$(docker ps -q -f name=$CONTAINER_NAME)" ]; then
    echo "Container $CONTAINER_NAME is already running."
    exit 0
fi

echo "Running container $CONTAINER_NAME on port $PORT..."
docker run -d -p "$PORT:$PORT" -t "$CONTAINER_NAME"

echo "Container started."
