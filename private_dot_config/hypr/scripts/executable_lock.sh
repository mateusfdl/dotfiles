#!/usr/bin/env bash
set -uo pipefail

if SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"; then
	"$SCRIPT_DIR/displays-on.sh" || true
fi

quickshell ipc call lockscreen lock
