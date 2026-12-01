#!/bin/bash
# stage-fps.sh <tag-or-commit> <fps-checkout> [<built-component-dir>]
#
# Refreshes the Foundation-Product-Sales checkout from <tag-or-commit> of this
# repository: everything in <fps-checkout> except .git, .gitignore and
# .gitattributes is replaced by `git archive <commit>:FPS`, then what
# Release/fps-exclusions.md lists as strip / strip-name is removed.
# <fps-checkout> must be a git repository with a clean tree, on main.
# <built-component-dir> is a Foundation-<token>/ folder holding
# Foundation.4dbase; it is copied into Components/ and the checkout's
# .gitignore is changed so that it is tracked.
# The changes are staged; nothing is committed or pushed.

set -euo pipefail

if [ $# -lt 2 ] || [ $# -gt 3 ]; then
	echo "usage: stage-fps.sh <tag-or-commit> <fps-checkout> [<built-component-dir>]" >&2
	exit 2
fi

ref="$1"
fps="$2"
built="${3:-}"
repo="$(git rev-parse --show-toplevel)"
commit="$(git -C "$repo" rev-parse --verify "$ref^{commit}")"

if ! git -C "$fps" rev-parse --is-inside-work-tree >/dev/null 2>&1 || [ "$(git -C "$fps" rev-parse --show-toplevel)" != "$(cd "$fps" && pwd -P)" ]; then
	echo "stage-fps.sh: $fps is not the top of a git repository" >&2
	exit 1
fi
fps="$(cd "$fps" && pwd -P)"
if [ -n "$(git -C "$fps" status --porcelain)" ]; then
	echo "stage-fps.sh: $fps has uncommitted changes" >&2
	exit 1
fi
branch="$(git -C "$fps" branch --show-current)"
if [ "$branch" != "main" ]; then
	echo "stage-fps.sh: $fps is on '${branch:-a detached HEAD}', not main" >&2
	exit 1
fi
if [ -n "$built" ] && [ ! -d "$built/Foundation.4dbase" ]; then
	echo "stage-fps.sh: $built has no Foundation.4dbase" >&2
	exit 1
fi
# Absolute now: the copy below runs after cd "$fps", where a relative path no longer resolves.
if [ -n "$built" ]; then built="$(cd "$built" && pwd -P)"; fi

# Read the manifest before archiving; the committed copy is the one that counts.
manifest="$(git -C "$repo" show "$commit:Release/fps-exclusions.md")"

# Unpack first, so a failed archive leaves the checkout untouched.
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
# Via a file: tar stops reading at the end marker, which would SIGPIPE a pipe.
git -C "$repo" archive --format=tar -o "$tmp.tar" "$commit:FPS"
tar -x -f "$tmp.tar" -C "$tmp"
rm -f "$tmp.tar"

find "$fps" -mindepth 1 -maxdepth 1 ! -name .git ! -name .gitignore ! -name .gitattributes -exec rm -rf -- {} +
find "$tmp" -mindepth 1 -maxdepth 1 ! -name .git ! -name .gitignore ! -name .gitattributes -exec mv -- {} "$fps"/ \;

cd "$fps"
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
				echo "stage-fps.sh: note: nothing matched '$path'" >&2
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

if [ -n "$built" ]; then
	mkdir -p Components
	cp -R "$built/Foundation.4dbase" Components/
	# Drop the "ignore the Foundation component" rule, so the bundled copy is tracked.
	sed -i '' -e '/^# Ignore the Foundation component$/d' -e '\|^\*\*/Foundation\.4dbase/\*$|d' .gitignore
	if [ -n "$(git check-ignore Components/Foundation.4dbase/* 2>/dev/null)" ]; then
		echo "stage-fps.sh: .gitignore still ignores Components/Foundation.4dbase" >&2
		exit 1
	fi
else
	# No built component: keep the checkout's placeholder telling the user where to put one.
	git checkout HEAD -- Components 2>/dev/null || true
	echo "stage-fps.sh: no built component given; the checkout will not run until Foundation is placed in Components/" >&2
fi

git add -A
echo "staged FPS from $commit into $fps ($removed removals)"
git status --short
version=""
if [ -n "$built" ]; then
	version="$(basename "$built" | sed -e 's/^Foundation-//')"
fi
echo
echo "suggested commit message:"
echo "  Refresh from f6 ${commit:0:8}${version:+, Foundation $version}"
