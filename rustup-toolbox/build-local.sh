#!/usr/bin/env bash

set -euo pipefail

dir="$(readlink -f "$(dirname "${BASH_SOURCE[0]}")")"

source "${dir}/../.env"
REPOSITORY="$(basename "${dir}")"

export DESTINATION="${REGISTRY}/${REPOSITORY}:${TAG}"

podman build \
  --build-arg=FEDORA_VERSION="$FEDORA_VERSION" \
  --build-arg=BUILD_ARCH="$BUILD_ARCH" \
  -t "$DESTINATION" \
  .
