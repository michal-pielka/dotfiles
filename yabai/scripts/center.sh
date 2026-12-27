#!/usr/bin/env bash
# Center a floating window on its display, keeping its size: center.sh WINDOW_ID

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

window=$(yabai -m query --windows --window "$1") || exit 1
display=$(yabai -m query --displays --display "$(jq .display <<<"$window")") || exit 1

position=$(jq -rn --argjson w "$window" --argjson d "$display" '
	($d.frame.x + ($d.frame.w - $w.frame.w) / 2 | floor) as $x
	| ($d.frame.y + ($d.frame.h - $w.frame.h) / 2 | floor) as $y
	| "\($x):\($y)"')

yabai -m window "$1" --move "abs:$position"
