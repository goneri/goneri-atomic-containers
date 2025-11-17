#!/bin/bash
set -eux

container=$1

podman rmi registry.fedoraproject.org/fedora-toolbox:42 || true
podman rmi quay.io/toolbx/ubuntu-toolbox:24.04 || true
podman build --tag localhost/goneri-${container}-new -f ${container}.Containerfile


podman stop goneri-${container} || true
toolbox rm ${container} || true
podman rmi localhost/goneri-${container}:latest || true
podman tag localhost/goneri-${container}-new:latest localhost/goneri-${container}:latest
podman rmi localhost/goneri-${container}-new:latest
toolbox create ${container} --image localhost/goneri-${container}
