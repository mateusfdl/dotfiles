#!/usr/bin/env bash
set -euo pipefail

readonly SHADER_DIR="$HOME/.config/hypr/shaders"

apply() {
	hyprctl eval "hl.config({ decoration = { screen_shader = \"$1\" } })" >/dev/null
}

current() {
	hyprctl getoption decoration:screen_shader -j | jq -r '.str'
}

usage() {
	printf 'usage: %s (--toggle <name> | --on <name> | --off)\n' "${0##*/}" >&2
	exit 2
}

shader_path() {
	local path="$SHADER_DIR/$1.frag"
	if [[ ! -f "$path" ]]; then
		printf 'no shader named %s in %s\n' "$1" "$SHADER_DIR" >&2
		exit 1
	fi
	printf '%s\n' "$path"
}

[[ $# -ge 1 ]] || usage

case "$1" in
--off)
	apply ""
	;;
--on)
	[[ $# -eq 2 ]] || usage
	apply "$(shader_path "$2")"
	;;
--toggle)
	[[ $# -eq 2 ]] || usage
	path=$(shader_path "$2")
	if [[ "$(current)" == "$path" ]]; then
		apply ""
	else
		apply "$path"
	fi
	;;
*)
	usage
	;;
esac
