#!/bin/bash

set -euo pipefail

# Entrypoint for the opencode image: serves the opencode API.
#
# The serve defaults below match the image's historical hardcoded arguments
# and can be overridden with environment variables. Any extra arguments
# (docker run arguments or Kubernetes container `args`) are appended, so
# additional `opencode serve` flags can be passed without rebuilding.
#
# Note: `opencode serve` only accepts --hostname, --port, --cors, --service
# and --stdio. Auto-accepting tool permissions is not a serve flag (the
# `--auto` flag exists only for interactive/run clients and is handled
# client-side); it is configured through opencode's `permissions` ruleset,
# e.g. via the OPENCODE_CONFIG_CONTENT environment variable.

exec opencode serve \
  --port "${OPENCODE_PORT:-4096}" \
  --hostname "${OPENCODE_HOSTNAME:-0.0.0.0}" \
  --cors "${OPENCODE_CORS:-opencode.mmontes-internal.duckdns.org}" \
  "$@"