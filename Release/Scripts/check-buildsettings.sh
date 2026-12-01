#!/bin/bash
# check-buildsettings.sh
#
# Compares Release/BuildSettings/buildApp-{20L,20R,21L,21R}.4DSettings.
# Exits non-zero, listing the differing lines, if they differ in anything other
# than lines matching a pattern in Release/BuildSettings/allowed-differences.txt.
#
# Also checks that the component's own colour scheme is "inherited" (or unset),
# so that its windows follow the host. A light or dark left over from testing
# would ship in the built component.

set -euo pipefail

dir="$(git rev-parse --show-toplevel)/Release/BuildSettings"
allowed="$dir/allowed-differences.txt"
base="$dir/buildApp-20L.4DSettings"

patterns="$(grep -v -e '^[[:space:]]*#' -e '^[[:space:]]*$' "$allowed" || true)"

status=0
for t in 20R 21L 21R; do
	# Lines starting "<" or ">" are the ones that differ between the pair.
	diffs="$(diff "$base" "$dir/buildApp-$t.4DSettings" | grep '^[<>]' || true)"
	if [ -n "$diffs" ] && [ -n "$patterns" ]; then
		diffs="$(echo "$diffs" | grep -v -E -f <(echo "$patterns") || true)"
	fi
	if [ -n "$diffs" ]; then
		echo "check-buildsettings: 20L and $t differ (< is 20L, > is $t):" >&2
		echo "$diffs" >&2
		status=1
	fi
done

scheme="$(grep -o 'color_scheme="[^"]*"' "$(git rev-parse --show-toplevel)/Project/Sources/settings.4DSettings" || true)"
if [ -n "$scheme" ] && [ "$scheme" != 'color_scheme="inherited"' ]; then
	echo "check-buildsettings: Project/Sources/settings.4DSettings has $scheme; it must be inherited" >&2
	status=1
fi

if [ $status -eq 0 ]; then
	echo "check-buildsettings: the four files agree"
fi
exit $status
