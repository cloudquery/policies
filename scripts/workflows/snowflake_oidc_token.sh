#!/usr/bin/env bash
set -euo pipefail

token=$(curl --silent --show-error --fail \
  --header "Authorization: bearer ${ACTIONS_ID_TOKEN_REQUEST_TOKEN}" \
  "${ACTIONS_ID_TOKEN_REQUEST_URL}&audience=snowflakecomputing.com" | jq -r .value)
echo "::add-mask::${token}" >&2
printf '%s' "${token}"
