#!/usr/bin/env bash
# Alacritty as daemon + client, like `foot-vim --server` / `foot-vim-client`.
#
#   open-terminal.sh --daemon      only make sure the daemon is running
#   open-terminal.sh [ARGS...]     open a window, ARGS go to `alacritty msg create-window`

ALACRITTY="${ALACRITTY_BIN:-/Applications/Alacritty.app/Contents/MacOS/alacritty}"
SOCKET="$HOME/.cache/alacritty-daemon.sock"

msg() { "$ALACRITTY" msg --socket "$SOCKET" "$@" >/dev/null 2>&1; }
running() { msg get-config --window-id -1; }

start_daemon() {
	running && return 0

	mkdir -p "${SOCKET%/*}"
	rm -f "$SOCKET" # a leftover socket would stop the daemon from starting

	# Go through `open` so the daemon outlives yabai restarts
	# Transparent keeps the close button, which yabai needs to close windows.
	# macOS counts points at 72 dpi, Linux at 96: 10.6 * 96 / 72 = 14.1
	open -gna Alacritty --args --daemon --socket "$SOCKET" \
		-o 'window.decorations="Transparent"' -o 'font.size=14.1'

	for _ in {1..50}; do
		running && return 0
		sleep 0.1
	done

	echo "open-terminal: alacritty daemon did not start" >&2
	return 1
}

if [[ "$1" == "--daemon" ]]; then
	start_daemon
	exit
fi

args=(create-window --working-directory "$HOME" "$@")
msg "${args[@]}" || { start_daemon && msg "${args[@]}"; }
