#!/bin/bash
# build-hostforms.sh
#
# Builds Resources/Fnd_Shell_Installer/HostForms.zip, the forms and pictures
# Fnd_Shell_Installer copies into a host database (see Fnd_Gen_InstallHostForm).
# Run it from the repository root whenever a host form changes in FPS and at
# every release Prepare. The zip is committed.
#
# The sources are the FPS copies: the forms under $FPS/Project/Sources/Forms and
# only the pictures those forms read, all kept in $FPS/Resources/Foundation. FPS
# is its own repository; $FPS defaults to ../Foundation-Product-Sales beside this
# one and may be set in the environment.
#
# It writes $FPS/Resources/Foundation/README.txt on every run, from the pictures
# list below (plain text: each picture's base name, the form that reads it and
# its @2x and _dark variants), and puts it in the zip beside the pictures.
# Fnd_Gen_InstallHostForm replaces the host's copy of that one file each time it
# installs a form; Fnd_Gen_HostFileStates does not report it as a picture.
#
# It also maintains Resources/Fnd_Shell_Installer/HostFormHashes.json, the hash
# of every file in the zip (key: its path inside the zip) followed by the hashes
# of every earlier shipped version of it. Element 0 is the version in the
# current zip. Fnd_Gen_HostFileStates reads the list; nothing is written to a
# host. A re-run with nothing changed leaves the JSON byte-identical.
#
#   build-hostforms.sh                         rebuild the zip, update element 0
#   build-hostforms.sh --history REF [REF...]  as above, and add the hashes the
#                                              same paths had at each git ref
#                                              (in the FPS repository) as earlier
#                                              versions; skips paths absent there
#
# Hash rule, identical here and in Fnd_Gen_HostFileStates: SHA-256, lowercase
# hex. A file ending .4DForm, .4dm or .json is text: every CR is removed and a
# leading UTF-8 BOM dropped before hashing. Anything else is hashed as raw bytes.

set -euo pipefail

cd "$(git rev-parse --show-toplevel)"
FPS="${FPS:-$(cd .. && pwd)/Foundation-Product-Sales}"
if [ ! -d "$FPS/Project/Sources/Forms" ]; then
	echo "build-hostforms.sh: no FPS project at $FPS (set FPS)" >&2
	exit 1
fi

history_refs=()
if [ "${1:-}" = "--history" ]; then
	shift
	history_refs=("$@")
elif [ $# -gt 0 ]; then
	echo "usage: build-hostforms.sh [--history REF [REF...]]" >&2
	exit 1
fi

forms=(Fnd_Tlbr_Toolbar Fnd_Tlbr_ToolbarClassic Fnd_Tlbr_ToolbarModern Fnd_IO_InputForm Fnd_IO_InputTemplate Fnd_IO_OutputTemplate Fnd_Out)
pictures=(
	Foundation/Fnd_Tlbr_HideThis.png
	Foundation/Fnd_Tlbr_Info_Mac.png
	Foundation/Fnd_Tlbr_Info_Win.png
	Foundation/Fnd_Tlbr_Tlbr_MacLarge.png
	Foundation/Fnd_Tlbr_Tlbr_MacSmall.png
	Foundation/Fnd_Tlbr_Tlbr_WinLarge.png
	Foundation/Fnd_Tlbr_Tlbr_WinSmall.png
	Foundation/Toolbar/Fnd_Tlbr_Highlight.png
	Foundation/Toolbar/Fnd_Tlbr_Highlight@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Highlight@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Highlight_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Info.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Info@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Info@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Info_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Large.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Large@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Large@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Large_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Small.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Small@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Small@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Line_Small_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Auto.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Auto@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Auto@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Auto_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Darker.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Darker@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Darker@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Darker_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Lighter.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Lighter@2x.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Lighter@2x_dark.png
	Foundation/Toolbar/Fnd_Tlbr_Tint_Lighter_dark.png
	Foundation/Fnd_IO_FirstRec.png
	Foundation/Fnd_IO_FirstRec@2x.png
	Foundation/Fnd_IO_FirstRec@2x_dark.png
	Foundation/Fnd_IO_FirstRec_dark.png
	Foundation/Fnd_IO_LastRec.png
	Foundation/Fnd_IO_LastRec@2x.png
	Foundation/Fnd_IO_LastRec@2x_dark.png
	Foundation/Fnd_IO_LastRec_dark.png
	Foundation/Fnd_IO_NextRec.png
	Foundation/Fnd_IO_NextRec@2x.png
	Foundation/Fnd_IO_NextRec@2x_dark.png
	Foundation/Fnd_IO_NextRec_dark.png
	Foundation/Fnd_IO_PrevRec.png
	Foundation/Fnd_IO_PrevRec@2x.png
	Foundation/Fnd_IO_PrevRec@2x_dark.png
	Foundation/Fnd_IO_PrevRec_dark.png
)

zip_file="$PWD/Resources/Fnd_Shell_Installer/HostForms.zip"
stage="$(mktemp -d)"
trap 'rm -rf "$stage"' EXIT

# README.txt, written from the pictures list so it cannot drift from the zip
readme="$FPS/Resources/Foundation/README.txt"
{
	cat <<'TXTEOF'
Foundation

This folder belongs to Foundation, the open-source 4D component
(https://foundation.open4dshell.com). It holds what Foundation keeps in this
database's Resources folder.

Pictures
Foundation's installer, the method Fnd_Shell_Installer, put the pictures here
after you agreed. They are read by the Foundation forms that were copied into
this database's Forms folder. Each form names its pictures as
/RESOURCES/Foundation/<file>.

Picture                           Form that uses it        Variants present
TXTEOF
	previous=""
	for picture in "${pictures[@]}"; do
		file="${picture#Foundation/}"
		base="${file%.png}"
		base="${base%@2x_dark}"
		base="${base%_dark}"
		base="${base%@2x}"
		if [ "$base" != "$previous" ]; then
			case "$base" in
				Toolbar/Fnd_Tlbr_*) form="Fnd_Tlbr_ToolbarModern" ;;
				Fnd_Tlbr_*) form="Fnd_Tlbr_ToolbarClassic" ;;
				Fnd_IO_*) form="Fnd_IO_InputForm" ;;
				*) form="(unknown)" ;;
			esac
			variants=""
			for suffix in @2x _dark @2x_dark; do
				for candidate in "${pictures[@]}"; do
					if [ "$candidate" = "Foundation/$base$suffix.png" ]; then
						variants="$variants $suffix"
					fi
				done
			done
			line="$(printf '%-33s %-24s %s' "$base.png" "$form" "${variants# }")"
			printf '%s\n' "${line%"${line##*[! ]}"}"
			previous="$base"
		fi
	done
	cat <<'TXTEOF'

The @2x files are for high-resolution displays and the _dark files for the dark
colour scheme. 4D picks them automatically from the plain name.

The installer never replaces a picture that is already here, so you may edit
one. Run Fnd_Shell_Installer at any time to see what Foundation would add and
which pictures differ from the ones it supplies.

List configuration
The folder Fnd_Out, which may not exist, holds one <Table>.json per table: the
list configuration (columns, layouts, the table's own Standard layout,
appearance) saved by the developer from Foundation's list window. Those files
are yours. The installer never creates, replaces or removes them, and they
belong in version control with the rest of the database. A database set up with
an earlier beta may still have them in Resources/Fnd_Out. Foundation reads them
from there until each is next saved, and saves here.

This file itself is rewritten each time the installer copies a form. Do not keep
notes in it.
TXTEOF
} > "$readme"

mkdir -p "$stage/Forms" "$stage/Resources"
for form in "${forms[@]}"; do
	# Fnd_Tlbr_Toolbar ships as the classic, whichever mode FPS is in (Fnd_Dev_ToolbarMode)
	source="$form"
	if [ "$form" = "Fnd_Tlbr_Toolbar" ]; then
		source="Fnd_Tlbr_ToolbarClassic"
	fi
	if [ ! -d "$FPS/Project/Sources/Forms/$source" ]; then
		echo "build-hostforms.sh: $FPS/Project/Sources/Forms/$source is missing" >&2
		exit 1
	fi
	COPYFILE_DISABLE=1 cp -R "$FPS/Project/Sources/Forms/$source" "$stage/Forms/$form"
done
for picture in "${pictures[@]}"; do
	if [ ! -f "$FPS/Resources/$picture" ]; then
		echo "build-hostforms.sh: $FPS/Resources/$picture is missing" >&2
		exit 1
	fi
	mkdir -p "$stage/Resources/$(dirname "$picture")"
	COPYFILE_DISABLE=1 cp "$FPS/Resources/$picture" "$stage/Resources/$picture"
done

mkdir -p "$stage/Resources/Foundation"
COPYFILE_DISABLE=1 cp "$readme" "$stage/Resources/Foundation/README.txt"

find "$stage" \( -name .DS_Store -o -name __MACOSX \) -prune -exec rm -rf {} +
xattr -cr "$stage" 2>/dev/null || true

# A fixed modification time, so a rebuild with nothing changed gives the same zip
find "$stage" -exec touch -t 202001010000 {} +

rm -f "$zip_file"
(cd "$stage" && find Forms Resources -type f | LC_ALL=C sort | COPYFILE_DISABLE=1 zip -X -q "$zip_file" -@)

echo "build-hostforms.sh: $(unzip -Z1 "$zip_file" | wc -l | tr -d ' ') files in $zip_file"

# Hash list. Refs are given oldest first; the newest is added first so the list
# reads newest to oldest after element 0.
hash_file="$PWD/Resources/Fnd_Shell_Installer/HostFormHashes.json"
python3 -I - "$zip_file" "$hash_file" "$FPS" ${history_refs[@]+"${history_refs[@]}"} <<'PYEOF'
import hashlib, json, subprocess, sys, zipfile

zip_path, json_path, fps, refs = sys.argv[1], sys.argv[2], sys.argv[3], sys.argv[4:]
TEXT = ('.4dform', '.4dm', '.json')

def digest(name, data):
    if name.lower().endswith(TEXT):
        data = data.replace(b'\r', b'')
        if data.startswith(b'\xef\xbb\xbf'):
            data = data[3:]
    return hashlib.sha256(data).hexdigest()

try:
    with open(json_path, encoding='utf-8') as f:
        hashes = json.load(f)
except FileNotFoundError:
    hashes = {}

archive = zipfile.ZipFile(zip_path)
names = sorted(n for n in archive.namelist() if not n.endswith('/'))

for name in names:
    current = digest(name, archive.read(name))
    hashes[name] = [current] + [h for h in hashes.get(name, []) if h != current]

for ref in reversed(refs):
    for name in names:
        source = name if name.startswith('Resources/') else 'Project/Sources/' + name
        result = subprocess.run(['git', '-C', fps, 'show', ref + ':' + source], capture_output=True)
        if result.returncode == 0:
            h = digest(name, result.stdout)
            if h not in hashes[name]:
                hashes[name].append(h)

# Keys no longer in the zip are kept: a host may still hold those files
with open(json_path, 'w', encoding='utf-8', newline='\n') as f:
    json.dump(dict(sorted(hashes.items())), f, indent='\t', ensure_ascii=False)
    f.write('\n')
print('build-hostforms.sh: %d paths in %s' % (len(hashes), json_path))
PYEOF
