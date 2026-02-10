#!/bin/bash
# stop.sh
# Stop ascii-art-web container

CONTAINER_NAME="ascii-art-web"

if [ "$(docker ps -q -f  ancestor=$CONTAINER_NAME)" ]; then
    echo "Stopping container $CONTAINER_NAME..."
    docker stop $(docker ps -q --filter ancestor="$CONTAINER_NAME")
    echo "Container stopped."
else
    echo "Container $CONTAINER_NAME is not running."
fi
