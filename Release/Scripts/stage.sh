#!/bin/bash
# stage.sh <tag-or-commit> <outdir>
#
# Exports the commit with git archive (never a working-tree copy) into <outdir>,
# then removes what Release/exclusions.md lists as strip / strip-name.
# The result is the Foundation-Shell snapshot. Component builds do not use it:
# they run from the f6 project itself.
#
# Two modes, chosen by what <outdir> is:
#   - <outdir> does not exist or is empty: the export is written into it.
#   - <outdir> is the top of an existing git repository, with a clean tree, on
#     main: that checkout is refreshed in place, as stage-fps.sh does. Everything
#     except .git is replaced by the export, so the tree is the export exactly
#     (.gitignore included; FPS keeps its own, this snapshot does not). The
#     changes are staged; nothing is committed or pushed.
# Any other non-empty <outdir> is an error.

set -euo pipefail

if [ $# -ne 2 ]; then
	echo "usage: stage.sh <tag-or-commit> <outdir>" >&2
	exit 2
fi

ref="$1"
out="$2"
repo="$(git rev-parse --show-toplevel)"
commit="$(git -C "$repo" rev-parse --verify "$ref^{commit}")"

# Refresh mode: an existing, non-empty <outdir> that is itself the top of a git repository.
refresh=0
if [ -e "$out" ] && [ -n "$(ls -A "$out")" ]; then
	if [ -d "$out" ] && git -C "$out" rev-parse --is-inside-work-tree >/dev/null 2>&1 && [ "$(git -C "$out" rev-parse --show-toplevel)" = "$(cd "$out" && pwd -P)" ]; then
		refresh=1
		out="$(cd "$out" && pwd -P)"
		if [ -n "$(git -C "$out" status --porcelain)" ]; then
			echo "stage.sh: $out has uncommitted changes" >&2
			exit 1
		fi
		branch="$(git -C "$out" branch --show-current)"
		if [ "$branch" != "main" ]; then
			echo "stage.sh: $out is on '${branch:-a detached HEAD}', not main" >&2
			exit 1
		fi
	else
		echo "stage.sh: $out exists and is not empty" >&2
		exit 1
	fi
fi

# Read the manifest before archiving; the committed copy is the one that counts.
manifest="$(git -C "$repo" show "$commit:Release/exclusions.md")"

# Via a file: tar stops reading at the end marker, which would SIGPIPE a pipe under pipefail.
tar_file="$(mktemp)"
git -C "$repo" archive --format=tar -o "$tar_file" "$commit"
if [ "$refresh" -eq 1 ]; then
	# Unpack first, so a failed archive leaves the checkout untouched.
	tmp="$(mktemp -d)"
	trap 'rm -rf "$tmp"' EXIT
	tar -x -f "$tar_file" -C "$tmp"
	rm -f "$tar_file"
	find "$out" -mindepth 1 -maxdepth 1 ! -name .git -exec rm -rf -- {} +
	find "$tmp" -mindepth 1 -maxdepth 1 ! -name .git -exec mv -- {} "$out"/ \;
else
	mkdir -p "$out"
	tar -x -f "$tar_file" -C "$out"
	rm -f "$tar_file"
fi

cd "$out"
shopt -s nullglob
removed=0
while IFS='|' read -r _ path rule _; do
	path="$(echo "$path" | sed -e 's/^[[:space:]]*`//' -e 's/`[[:space:]]*$//')"
	rule="$(echo "$rule" | tr -d '[:space:]')"
	case "$rule" in
		strip)
			# Empty IFS: the unquoted expansion globs but does not split on spaces.
			IFS='' matches=( $path )
			if [ ${#matches[@]} -eq 0 ]; then
				echo "stage.sh: warning: nothing matched '$path'" >&2
			else
				rm -rf -- "${matches[@]}"
				removed=$((removed + ${#matches[@]}))
			fi
			;;
		strip-name)
			while IFS= read -r -d '' hit; do
				rm -rf -- "$hit"
				removed=$((removed + 1))
			done < <(find . -name .git -prune -o -name "$path" -print0)
			;;
	esac
done <<< "$(echo "$manifest" | grep '^| `')"

echo "$commit" > .staged-from
echo "staged $commit into $out ($removed removals)"

if [ "$refresh" -eq 1 ]; then
	git add -A
	git status --short
	version=""
	if [ -f Resources/InfoPlist.json ]; then
		version="$(sed -n 's/^[[:space:]]*"CFBundleShortVersionString"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' Resources/InfoPlist.json | head -n 1)"
	fi
	echo
	if [ -n "$version" ]; then
		echo "suggested commit message:"
		echo "  Foundation $version"
	else
		echo "stage.sh: could not read CFBundleShortVersionString from Resources/InfoPlist.json" >&2
		echo "suggested commit message:"
		echo "  Foundation ${commit:0:8}"
	fi
fi
