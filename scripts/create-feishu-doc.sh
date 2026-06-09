#!/usr/bin/env bash
set -euo pipefail

PROFILE="${FEISHU_PROFILE:-dodo-feishu-new}"
PARENT_TOKEN="${FEISHU_PARENT_TOKEN:-}"
CONTENT_FILE="${1:-templates/intensive-reading.xml}"

if [[ -z "$PARENT_TOKEN" ]]; then
  echo "Please set FEISHU_PARENT_TOKEN before running this script." >&2
  exit 1
fi

lark-cli --profile "$PROFILE" docs +create \
  --api-version v2 \
  --as user \
  --parent-token "$PARENT_TOKEN" \
  --content "@$CONTENT_FILE"

