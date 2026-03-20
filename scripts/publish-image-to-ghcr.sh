#!/usr/bin/env bash
set -euo pipefail

# Supports mirroring any public container image into GHCR.

SOURCE_IMAGE="${SOURCE_IMAGE:-nginx}"
SOURCE_TAG="${SOURCE_TAG:-alpine}"
TARGET_IMAGE="${TARGET_IMAGE:-}"
TARGET_TAG="${TARGET_TAG:-$SOURCE_TAG}"
ALIAS_TAG="${ALIAS_TAG:-}"
PUSH_IMAGE="${PUSH_IMAGE:-0}"

readonly IMAGE_PATTERN='^[a-z0-9]+([._/-][a-z0-9]+)*$'
readonly TAG_PATTERN='^[A-Za-z0-9_][A-Za-z0-9._-]{0,127}$'

require_value() {
  local value="$1"
  local name="$2"

  if [[ -z "$value" ]]; then
    echo "Missing required value: $name" >&2
    exit 1
  fi
}

validate_pattern() {
  local value="$1"
  local name="$2"
  local pattern="$3"

  if [[ ! "$value" =~ $pattern ]]; then
    echo "Invalid $name: $value" >&2
    exit 1
  fi
}

require_value "$TARGET_IMAGE" "TARGET_IMAGE"
validate_pattern "$SOURCE_IMAGE" "SOURCE_IMAGE" "$IMAGE_PATTERN"
validate_pattern "$TARGET_IMAGE" "TARGET_IMAGE" "$IMAGE_PATTERN"
validate_pattern "$SOURCE_TAG" "SOURCE_TAG" "$TAG_PATTERN"
validate_pattern "$TARGET_TAG" "TARGET_TAG" "$TAG_PATTERN"

if [[ -n "$ALIAS_TAG" ]]; then
  validate_pattern "$ALIAS_TAG" "ALIAS_TAG" "$TAG_PATTERN"
fi

SOURCE_REF="${SOURCE_IMAGE}:${SOURCE_TAG}"
TARGET_REF="${TARGET_IMAGE}:${TARGET_TAG}"

echo "Pulling ${SOURCE_REF}"
docker pull "$SOURCE_REF"

echo "Tagging ${SOURCE_REF} as ${TARGET_REF}"
docker tag "$SOURCE_REF" "$TARGET_REF"

if [[ -n "$ALIAS_TAG" && "$ALIAS_TAG" != "$TARGET_TAG" ]]; then
  ALIAS_REF="${TARGET_IMAGE}:${ALIAS_TAG}"
  echo "Tagging ${SOURCE_REF} as ${ALIAS_REF}"
  docker tag "$SOURCE_REF" "$ALIAS_REF"
fi

if [[ "$PUSH_IMAGE" != "1" ]]; then
  echo "Skipping push because PUSH_IMAGE=${PUSH_IMAGE}"
  exit 0
fi

echo "Pushing ${TARGET_REF}"
docker push "$TARGET_REF"

if [[ -n "${ALIAS_REF:-}" ]]; then
  echo "Pushing ${ALIAS_REF}"
  docker push "$ALIAS_REF"
fi
