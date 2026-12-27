#!/usr/bin/env bash
# macOS version of scripts/screenocr_select.sh (brew install tesseract tesseract-lang)

export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

notify() { osascript -e "display notification \"$1\" with title \"Screen OCR\""; }

dir=$(mktemp -d) || exit 1
trap 'rm -rf "$dir"' EXIT

screencapture -i -x "$dir/shot.png"
[[ -s "$dir/shot.png" ]] || exit 0 # selection cancelled

text=$(tesseract "$dir/shot.png" stdout -l eng+pol 2>/dev/null)

if [[ -n "$text" ]]; then
	printf '%s' "$text" | LC_CTYPE=UTF-8 pbcopy
	notify "Text copied to clipboard"
else
	notify "No text found"
fi
