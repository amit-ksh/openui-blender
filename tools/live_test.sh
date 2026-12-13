#!/usr/bin/env bash
# OPT-IN live end-to-end tests against a real model (never run by CI).
#
#   bash tools/live_test.sh [blender] [runs]
#
# Reads NEBIUS_API_KEY from .env.local in the repo root (gitignored, never printed or copied;
# only that one variable is loaded). An exported NEBIUS_API_KEY works too. This host runs its
# real LLM client, runtime and renderer against the model, checks the result and records the
# stream to <host>/samples/live/ (*.stream.json and *.oui). Costs a few model calls per run.
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
which="${1:-blender}"
runs="${2:-1}"

if [ -z "${NEBIUS_API_KEY:-}" ] && [ -f "$ROOT/.env.local" ]; then
	NEBIUS_API_KEY="$(sed -n 's/^NEBIUS_API_KEY=//p' "$ROOT/.env.local" | head -n1 | tr -d '\r"'"'")"
	export NEBIUS_API_KEY
fi
if [ -z "${NEBIUS_API_KEY:-}" ]; then
	echo "SKIP live tests: no NEBIUS_API_KEY (put it in .env.local or export it)"
	exit 0
fi
# The presets pick NEBIUS_API_KEY themselves; make sure no other key shadows it.
unset OPENUI_API_KEY OPENUI_BASE_URL OPENUI_MODEL

status=0
BLENDER="${BLENDER:-}"
if [ -z "$BLENDER" ]; then
	for c in "/c/Program Files/Blender Foundation/Blender 5.2/blender.exe" "/c/Program Files/Blender Foundation/Blender 4.2/blender.exe"; do
		[ -z "$BLENDER" ] && [ -x "$c" ] && BLENDER="$c"
	done
	[ -z "$BLENDER" ] && BLENDER="$(type -P blender 2>/dev/null || true)"
fi

for i in $(seq 1 "$runs"); do
	echo "######## live run $i/$runs"
	if [ "$which" = blender ]; then
		echo "== blender"
		if [ -n "$BLENDER" ]; then
			"$BLENDER" -b --factory-startup --python-exit-code 1 --python "$ROOT/blender/tests/live_blender.py" 2>&1 \
				| grep -vE "^Blender |^Read prefs|^$|Warning: .*(OpenGL|GPU)"
			[ "${PIPESTATUS[0]}" -eq 0 ] || status=1
		else
			echo "(Blender not found; set BLENDER)"; status=1
		fi
	fi
done
exit $status
