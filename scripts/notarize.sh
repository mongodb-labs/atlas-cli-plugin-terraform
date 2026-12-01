#!/usr/bin/env bash

set -Eeou pipefail

if [[ -f "${artifact:?}" ]]; then
  echo "notarizing package ${artifact}"

  docker run \
    -e GRS_CONFIG_USER1_USERNAME="${ARTIFACTORY_SIGN_USER}" \
    -e GRS_CONFIG_USER1_PASSWORD="${ARTIFACTORY_SIGN_PASSWORD}" \
    --rm -v "$(pwd)":"$(pwd)" -w "$(pwd)" \
    "${ECR_REGISTRY:-901841024863.dkr.ecr.us-east-1.amazonaws.com}/release-infrastructure/garasign-gpg" \
    /bin/bash -c "gpgloader && gpg --yes -v --armor -o ${artifact}.sig --detach-sign ${artifact}"
fi

echo "Signing of ${artifact} completed."
