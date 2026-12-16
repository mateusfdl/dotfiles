#!/usr/bin/env bash
set -uo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)" || exit 1
readonly SCRIPT_DIR

restore() {
	"$SCRIPT_DIR/displays-on.sh"
}

trap restore EXIT

for monitor in $(hyprctl -j monitors all | jq -r '.[] | select(.dpmsStatus) | .name'); do
	hyprctl dispatch "hl.dsp.dpms({ monitor = \"$monitor\" })" >/dev/null
done

sleep 1
