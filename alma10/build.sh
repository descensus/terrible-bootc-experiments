#!/bin/bash

IMAGE_NAME="bootc-alma10-base"
REGISTRY="myregistry/bootc"

time podman build --runtime-flag debug \
       --security-opt=label=disable \
       --cap-add=all \
       --device /dev/fuse \
       --iidfile /tmp/image-id \
       -t ${REGISTRY}/${IMAGE_NAME}:latest . && \

# chunkin
time podman run \
                --rm --privileged \
                --security-opt=label=disable \
                -v /var/lib/containers:/var/lib/containers:z \
                quay.io/centos-bootc/centos-bootc:stream10 \
                /usr/libexec/bootc-base-imagectl rechunk \
                ${REGISTRY}/${IMAGE_NAME}:latest ${REGISTRY}/rechunked-${IMAGE_NAME}:latest && \
                podman tag ${REGISTRY}/rechunked-${IMAGE_NAME}:latest ${REGISTRY}/${IMAGE_NAME}:latest && \
                podman rmi ${REGISTRY}/rechunked-${IMAGE_NAME}:latest
