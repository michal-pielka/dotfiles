#!/usr/bin/env bash
# Move the focused window to a Space and follow it: send.sh SPACE

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

id=$(yabai -m query --windows id --window | tr -dc '0-9')
[[ -n "$id" ]] || exit 1

yabai -m window "$id" --space "$1" || exit 1
yabai -m space --focus "$1"
yabai -m window --focus "$id"
