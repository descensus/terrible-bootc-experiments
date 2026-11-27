#!/bin/bash

IMAGE_NAME="bootc-alma9-gnome"
REGISTRY="myregistry/bootc"

time podman run \
    --rm \
    -it \
    --privileged \
    --pull=newer \
    --security-opt label=type:unconfined_t \
    -v $(pwd)/output:/output \
    -v $(pwd)/config.toml:/config.toml:ro \
    -v /var/lib/containers/storage:/var/lib/containers/storage \
       quay.io/centos-bootc/bootc-image-builder:latest \
     --type qcow2  --config /config.toml --tls-verify=true ${REGISTRY}/${IMAGE_NAME}:latest
