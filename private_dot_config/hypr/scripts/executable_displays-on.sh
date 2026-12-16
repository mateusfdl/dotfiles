#!/usr/bin/env bash
set -uo pipefail

readonly ATTEMPTS=50

toggle() {
	hyprctl dispatch "hl.dsp.dpms({ monitor = \"$1\" })" >/dev/null
}

for monitor in $(hyprctl -j monitors all | jq -r '.[] | select(.dpmsStatus == false) | .name'); do
	toggle "$monitor"
done

for _ in $(seq "$ATTEMPTS"); do
	if hyprctl -j monitors all | jq -e 'all(.dpmsStatus) and (map(select(.name != "FALLBACK")) | length > 0)' >/dev/null 2>&1; then
		exit 0
	fi
	sleep 0.1
done

exit 1
