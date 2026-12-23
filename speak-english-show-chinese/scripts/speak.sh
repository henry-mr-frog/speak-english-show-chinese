#!/bin/sh
# macOS: reads English text aloud in the background. Usage: speak.sh "text" [words per minute], or speak.sh --stop
pidfile="${TMPDIR:-/tmp}/speak-english.pid"
if [ -f "$pidfile" ]; then
  old=$(cat "$pidfile")
  case "$(ps -p "$old" -o comm= 2>/dev/null)" in *say) kill "$old" ;; esac
  rm -f "$pidfile"
fi
[ "$1" = "--stop" ] && { echo "Stopped."; exit 0; }
[ -n "$1" ] || { echo "No text to read." >&2; exit 1; }
command -v say >/dev/null || { echo "This script needs macOS." >&2; exit 1; }
voice=$(say -v '?' | grep -m1 'en_US' | sed -E 's/ +en_US.*//')
printf '%s' "$1" | say ${voice:+-v "$voice"} -r "${2:-160}" -f - >/dev/null 2>&1 &
echo $! > "$pidfile"
echo "Reading."
