#!/bin/bash

IMAGE_NAME="sonu7873/flask-app"
IMAGE_TAG="001"

echo "Checking image in Docker Hub..."

docker manifest inspect $IMAGE_NAME:$IMAGE_TAG > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "Image already exists. Skipping build & push."
    exit 0
fi

echo "Building image..."

docker build -t $IMAGE_NAME:$IMAGE_TAG .

echo "Logging into Docker Hub..."

docker login

echo "Pushing image..."

docker push $IMAGE_NAME:$IMAGE_TAG

echo "Done."
