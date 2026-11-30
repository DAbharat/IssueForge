#!/usr/bin/env bash
set -eu

: "${RENDER_URL:?RENDER_URL must be set}"

base_url="${RENDER_URL%/}"
curl --fail --silent --show-error --max-time 20 "${base_url}/api/health"
