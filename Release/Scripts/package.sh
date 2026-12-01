#!/bin/bash
# package.sh <version> [--dry-run] [targets...]
#
# Builds, signs, notarises and staples one DMG per target from the components
# already built in Builds/Components/Foundation-<token>/, zips the same component
# for Windows users (ditto keeps the code signature; notarisation is recorded
# with Apple against the code, not the container), then records SHA-256s.
# Targets: 20L 20R 21L 21R (default: all). Output: Builds/Installers/.
# --dry-run prints the dmgcanvas commands (password shown as ****) and runs
# the preflight checks only; nothing is built or uploaded to Apple.
# The checksums file covers every target packaged for the version, so a
# single-target run keeps the other targets' lines.
#
# Credentials are never kept in the repo. Each target uses, in order:
#   1. the DMG Canvas document in Builds/DMG Canvas Scripts/ (gitignored), which
#      already carries the signing identity and notarisation settings, so no
#      credential is passed at all;
#   2. else the scrubbed copy in Release/Templates/, with the identity, Apple ID
#      and team ID from FND_SIGN_IDENTITY / FND_NOTARY_APPLE_ID / FND_NOTARY_TEAM_ID
#      or Release/notary.local, and the password from the keychain item named by
#      FND_NOTARY_KEYCHAIN_SERVICE (default Foundation-Notary).

set -euo pipefail

usage() { echo "usage: package.sh <version> [--dry-run] [targets...]" >&2; exit 2; }

[ $# -ge 1 ] || usage
version="$1"
shift
dry=0
targets=()
for arg in "$@"; do
	case "$arg" in
		--dry-run) dry=1 ;;
		20L|20R|21L|21R) targets+=("$arg") ;;
		*) usage ;;
	esac
done
[ ${#targets[@]} -gt 0 ] || targets=(20L 20R 21L 21R)

repo="$(git rev-parse --show-toplevel)"
installers="$repo/Builds/Installers"

label_of() { case "$1" in 20L) echo "20 LTS" ;; 20R) echo "20 R" ;; 21L) echo "21 LTS" ;; 21R) echo "21 R" ;; esac; }

fail() { echo "package.sh: $*" >&2; exit 1; }

# --- Preflight -------------------------------------------------------------
command -v dmgcanvas >/dev/null || fail "dmgcanvas not found on PATH"

plist_version="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1], encoding="utf-8-sig"))["CFBundleShortVersionString"])' "$repo/Resources/InfoPlist.json")"
[ "$plist_version" = "$version" ] || fail "version $version does not match Resources/InfoPlist.json ($plist_version)"

for t in "${targets[@]}"; do
	comp="$repo/Builds/Components/Foundation-$t/Foundation.4dbase"
	[ -d "$comp" ] || fail "missing $comp"
	# A bundle verifies as a whole; the flat 20 LTS folder does not, so fall back to its dylib.
	if ! codesign --verify "$comp" 2>/dev/null; then
		codesign --verify "$comp/Libraries/lib4d-arm64.dylib" 2>/dev/null || fail "codesign --verify failed for $t ($comp)"
	fi
	[ -d "$repo/Release/Templates/Foundation $(label_of "$t").dmgcanvas" ] || fail "missing template for $t"
done

# --- Credentials (only for targets without a local DMG Canvas document) --------

local_template() { echo "$repo/Builds/DMG Canvas Scripts/Foundation $(label_of "$1").dmgcanvas"; }

need_credentials=0
for t in "${targets[@]}"; do
	[ -d "$(local_template "$t")" ] || need_credentials=1
done

password=""
if [ $need_credentials -eq 1 ]; then
	local_value() { # key -> value from Release/notary.local, empty if absent
		local f="$repo/Release/notary.local"
		[ -f "$f" ] && sed -n "s/^$1=//p" "$f" | tail -1 || true
	}
	apple_id="${FND_NOTARY_APPLE_ID:-$(local_value APPLE_ID)}"
	team_id="${FND_NOTARY_TEAM_ID:-$(local_value TEAM_ID)}"
	identity="${FND_SIGN_IDENTITY:-$(local_value SIGN_IDENTITY)}"
	[ -n "$apple_id" ] || fail "no Apple ID: set FND_NOTARY_APPLE_ID or APPLE_ID in Release/notary.local"
	[ -n "$team_id" ] || fail "no team ID: set FND_NOTARY_TEAM_ID or TEAM_ID in Release/notary.local"
	[ -n "$identity" ] || fail "no signing identity: set FND_SIGN_IDENTITY or SIGN_IDENTITY in Release/notary.local"
	service="${FND_NOTARY_KEYCHAIN_SERVICE:-Foundation-Notary}"
	if ! password="$(security find-generic-password -s "$service" -w 2>/dev/null)"; then
		msg="no keychain item '$service'. Create it with: security add-generic-password -a <AppleID> -s $service -w"
		if [ $dry -eq 1 ]; then echo "package.sh: warning: $msg" >&2; password="placeholder"; else fail "$msg"; fi
	fi
	# An item can exist with an empty password; dmgcanvas would then fail only after
	# signing, at the upload to Apple. Refuse it here, dry run included.
	[ -n "$password" ] || fail "keychain item '$service' has an empty password. Replace it with: security add-generic-password -U -a <AppleID> -s $service -w"
fi

# --- Build -----------------------------------------------------------------

mkdir -p "$installers"

for t in "${targets[@]}"; do
	label="$(label_of "$t")"
	comp="$repo/Builds/Components/Foundation-$t/Foundation.4dbase"
	dmg="$installers/Foundation-$version-$t.dmg"
	template="$(local_template "$t")"

	# arsonntjqk is the title text object in all four templates.
	if [ -d "$template" ]; then
		cmd=(dmgcanvas "$template" "$dmg"
			-volumeName "Foundation $version ($label)"
			-setTextString arsonntjqk "Foundation $label"
			-setFilePath Foundation.4dbase "$comp")
	else
		template="$repo/Release/Templates/Foundation $label.dmgcanvas"
		cmd=(dmgcanvas "$template" "$dmg"
			-volumeName "Foundation $version ($label)"
			-setTextString arsonntjqk "Foundation $label"
			-setFilePath Foundation.4dbase "$comp"
			-identity "$identity"
			-notarizationAppleID "$apple_id"
			-notarizationPassword "$password"
			-notarizationTeamID "$team_id")
	fi

	if [ -e "$dmg" ]; then echo "package.sh: warning: overwriting $dmg" >&2; fi

	zip="$installers/Foundation-$version-$t.zip"

	if [ $dry -eq 1 ]; then
		shown=("${cmd[@]}")
		for i in "${!shown[@]}"; do [ -n "$password" ] && [ "${shown[$i]}" = "$password" ] && shown[$i]='****'; done
		printf 'rm -f %q\n' "$dmg"
		printf '%q ' "${shown[@]}"; echo
		echo "xcrun stapler validate $dmg"
		echo "spctl -a -t open --context context:primary-signature -v $dmg"
		printf 'ditto -c -k --sequesterRsrc --keepParent %q %q\n' "$comp" "$zip"
	else
		rm -f "$dmg"
		"${cmd[@]}"
		# Gatekeeper gate: a DMG that is not stapled, or that spctl rejects, is deleted
		# and stops the run here, before the ZIP, the documentation export and the
		# checksums, so no rejected DMG is left behind to be shipped by mistake.
		xcrun stapler validate "$dmg" || { rm -f "$dmg"; fail "stapler validate failed for $t; $dmg deleted"; }
		spctl -a -t open --context context:primary-signature -v "$dmg" || { rm -f "$dmg"; fail "spctl rejected $t; $dmg deleted"; }

		# The ZIP is the same component for Windows hosts (and anyone who prefers a zip).
		# --sequesterRsrc is required: Foundation.4DZ is signed as a flat file, and a
		# flat-file signature lives in extended attributes, which ditto parks in __MACOSX/.
		# With --norsrc the unzipped bundle reports "code object is not signed at all".
		# Windows users can ignore or delete __MACOSX/. Prove the signature on the way out.
		rm -f "$zip"
		ditto -c -k --sequesterRsrc --keepParent "$comp" "$zip"
		check="$(mktemp -d)"
		ditto -x -k "$zip" "$check"
		if ! codesign --verify --deep --strict "$check/Foundation.4dbase" 2>/dev/null; then
			codesign --verify --strict "$check/Foundation.4dbase/Libraries/lib4d-arm64.dylib" || fail "signature did not survive zipping for $t"
		fi
		rm -rf "$check"
	fi
done

# --- Public documentation -------------------------------------------------
# The component carries the documentation written between the two passes of
# Fnd_FCS_WriteDocumentation, with the private methods excluded, so it is the set
# the web site may publish. Copy it out of the first built target so the site
# refresh (scripts/build-docs.mjs in the open4dshell.com repository) never reads
# the repository's own Documentation/, which holds the private methods again.
if [ $dry -eq 0 ]; then
	docs_out="$repo/Builds/Docs/Foundation-$version"
	comp="$repo/Builds/Components/Foundation-${targets[0]}/Foundation.4dbase"
	docs_in="$comp/Contents/Documentation"
	[ -d "$docs_in" ] || docs_in="$comp/Documentation"   # the flat 20 LTS layout
	if [ -d "$docs_in" ]; then
		# Build the new copy beside the old, then swap by rename: Finder rewriting
		# .DS_Store in an open folder makes rm -rf fail mid-delete.
		mkdir -p "$repo/Builds/Docs"
		docs_new="$(mktemp -d "$repo/Builds/Docs/.Foundation-$version.XXXXXX")"
		chmod 755 "$docs_new"   # mktemp -d makes it 700
		ditto "$docs_in" "$docs_new/Documentation"
		[ -f "$repo/Documentation/Foundation-History.json" ] && cp "$repo/Documentation/Foundation-History.json" "$docs_new/Documentation/"
		docs_old=""
		if [ -e "$docs_out" ]; then
			docs_old="$(mktemp -d "$repo/Builds/Docs/.Foundation-$version.old.XXXXXX")"
			mv "$docs_out" "$docs_old/previous"
		fi
		mv "$docs_new" "$docs_out"
		if [ -n "$docs_old" ]; then
			removed=0
			for attempt in 1 2 3; do
				if rm -rf "$docs_old" 2>/dev/null; then removed=1; break; fi
				sleep 1
			done
			[ $removed -eq 1 ] || echo "package.sh: warning: could not remove $docs_old; delete it by hand" >&2
		fi
		echo "public documentation copied to $docs_out (from ${targets[0]})"
	else
		echo "package.sh: warning: no Documentation folder in $comp; site docs not exported" >&2
	fi
fi

# --- Checksums -------------------------------------------------------------
if [ $dry -eq 1 ]; then
	echo "(dry run: no checksums written)"
else
	sums="$installers/Foundation-$version-checksums.txt"
	sums_tmp="$(mktemp "$installers/.checksums.XXXXXX")"
	for t in 20L 20R 21L 21R; do
		d="Foundation-$version-$t.dmg"; z="Foundation-$version-$t.zip"
		if [ -f "$installers/$d" ] && [ -f "$installers/$z" ]; then
			(cd "$installers" && shasum -a 256 "$d" "$z") >> "$sums_tmp"
		elif [ -f "$installers/$d" ] || [ -f "$installers/$z" ]; then
			echo "package.sh: warning: only one of $d / $z exists for $t" >&2
			for f in "$d" "$z"; do
				[ -f "$installers/$f" ] && (cd "$installers" && shasum -a 256 "$f") >> "$sums_tmp"
			done
		fi
	done
	chmod 644 "$sums_tmp"
	mv "$sums_tmp" "$sums"
	cat "$sums"
fi
