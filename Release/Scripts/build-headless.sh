#!/bin/zsh
# build-headless.sh <tag-or-commit> [--test] [--no-install] [--keep] [targets...]
#
# Builds the Foundation component for each target from a git archive of the
# commit, with that target's 4D running headless. Nothing is opened in the
# working tree, so 4D sessions that have this project or FPS open are left alone and the
# tree is not rewritten. This is how beta.3, beta.4 and rc.1 were built.
#
# Targets: 20L 20R 21L 21R (default: all four). For each one it
#   1. exports the commit into a fresh work folder;
#   2. adds a throwaway start-up method that compiles, runs
#      Fnd_FCS_BuildComponent (which signs) and quits;
#   3. checks the result: 0 compile errors, a library built in this run, a valid
#      signature on it;
#   4. copies the component to Builds/Components/Foundation-<target>/, unless
#      --no-install;
#   5. with --test, runs the unit tests interpreted on a second export.
# Then run package.sh to make, notarise and staple the installers.
#
# Build number (FND-137): the commit count (git rev-list --count) and short hash
# of the commit are stamped into each export's Resources/InfoPlist.json only, never
# the working tree; step 3 also checks the number reached the built component.
#
# --test        also run the unit tests (adds under a minute per target)
# --no-install  leave Builds/Components alone; the build stays in the work folder
# --keep        keep the work folders (they are removed on success otherwise)
#
# The 4D for a target is /Applications/4D/<major>/<LTS|R>/4D.app.
# Exit status is non-zero if any target fails; later targets still run.
#
# Known and accepted: the throwaway method bbb_DELETE_Build is compiled into
# each library (private, invisible, no source ships).
#
# Expected headless test results: no failures. Test_Fnd_Wnd skips its window
# checks when no window can open, as headless; 21 R runs fewer assertions than
# the others by design (Test_Fnd_Date).
#
# Components: 4D 21 resolves dependencies.json through the GitHub API on every
# start, anonymously (60 requests an hour per IP), and a fresh export has
# nothing cached, so a few runs exhaust it and 4D Progress goes missing. Where
# the 4D install has a Components folder beside 4D.app (every 21 install), each
# export gets that folder's 4D Progress, the only one Foundation uses, and an
# empty dependencies.json: no network, and the version always matches the 4D.

set -u
repo="$(cd "$(dirname "$0")/../.." && pwd)"
ref=""; run_tests=0; install=1; keep=0; targets=()

for arg in "$@"; do
	case "$arg" in
		--test) run_tests=1 ;;
		--no-install) install=0 ;;
		--keep) keep=1 ;;
		20L|20R|21L|21R) targets+=("$arg") ;;
		-*) echo "unknown option: $arg" >&2; exit 2 ;;
		*) [ -z "$ref" ] && ref="$arg" || { echo "unknown target: $arg" >&2; exit 2; } ;;
	esac
done
[ -n "$ref" ] || { echo "usage: build-headless.sh <tag-or-commit> [--test] [--no-install] [--keep] [targets...]" >&2; exit 2; }
[ ${#targets[@]} -gt 0 ] || targets=(20L 20R 21L 21R)

commit="$(git -C "$repo" rev-parse --verify --quiet "$ref^{commit}")" || { echo "not a commit: $ref" >&2; exit 2; }
work="$(mktemp -d "${TMPDIR:-/tmp}/fnd-build.XXXXXX")"
build_n="$(git -C "$repo" rev-list --count "$commit")"
build_h="$(git -C "$repo" rev-parse --short=8 "$commit")"
echo "building $ref, build $build_n ($build_h), in $work"

local_components() { # <export folder>: 4D Progress from beside the app, no dependency resolution
	local progress="${app:h}/Components/4D Progress.4dbase"
	[ -d "$progress" ] || return 0
	mkdir -p "$1/Components" && ditto "$progress" "$1/Components/4D Progress.4dbase"
	printf '{\n\t"dependencies": {}\n}\n' > "$1/Project/Sources/dependencies.json"
}

read_json() { # <file> <python expression over d>
	python3 -I -c "import json,sys; d=json.load(open(sys.argv[1],encoding='utf-8-sig')); print($2)" "$1" 2>/dev/null
}

failed=()
for tok in "${targets[@]}"; do
	case "$tok" in *L) line=LTS ;; *) line=R ;; esac
	app="/Applications/4D/${tok[1,2]}/$line/4D.app"
	run="$work/build$tok"
	echo "== $tok  $(date +%H:%M:%S)  $(defaults read "$app/Contents/Info.plist" CFBundleShortVersionString 2>/dev/null)"
	if [ ! -x "$app/Contents/MacOS/4D" ]; then echo " no 4D at $app"; failed+=("$tok"); continue; fi

	mkdir -p "$run/Data"
	git -C "$repo" archive "$commit" | tar -x -C "$run"
	python3 -I - "$run/Resources/InfoPlist.json" "$build_n" "$build_h" <<'PY'
import json, sys
path, n, h = sys.argv[1:4]
d = json.load(open(path, encoding='utf-8-sig'))
d['CFBundleVersion'] = str(n)
d['FndBuildCommit'] = h
with open(path, 'w', encoding='utf-8', newline='\n') as f:
    json.dump(d, f, indent='\t', ensure_ascii=False)
    f.write('\n')
PY
	local_components "$run"
	cat > "$run/Project/Sources/Methods/bbb_DELETE_Build.4dm" <<'EOF'
//%attributes = {"lang":"en"}
// Throwaway: headless build of the Foundation component (Release/Scripts/build-headless.sh)
var $compile_o : Object
var $log_t : Text

$log_t:=Get 4D folder(Database folder)+"build-result.json"
$compile_o:=Compile project(New object("targets"; New collection))
TEXT TO DOCUMENT($log_t; JSON Stringify(New object("stage"; "compiled"; "v4D"; Application version; "compile"; $compile_o); *))

If ($compile_o.success)
	OK:=1
	Fnd_FCS_BuildComponent
	TEXT TO DOCUMENT($log_t; JSON Stringify(New object("stage"; "built"; "v4D"; Application version; "OK"; OK; "errors"; $compile_o.errors); *))
End if

QUIT 4D
EOF
	started=$(date +%s)
	(cd "$run" && perl -e 'alarm 1500; exec @ARGV' "$app/Contents/MacOS/4D" --headless \
		--project="$run/Project/Foundation 6.4DProject" --data="$run/Data/data.4DD" --create-data \
		--startup-method=bbb_DELETE_Build > "$run/stdout.log" 2>&1)
	echo " 4D exit $?"

	res="$run/build-result.json"
	stage="$(read_json "$res" "d.get('stage')")"
	errors="$(read_json "$res" "sum(1 for x in (d.get('errors') or d.get('compile',{}).get('errors',[])) if x.get('isError'))")"
	warnings="$(read_json "$res" "sum(1 for x in (d.get('errors') or d.get('compile',{}).get('errors',[])) if not x.get('isError'))")"
	echo " stage ${stage:-none}  v4D $(read_json "$res" "d.get('v4D')")  errors ${errors:-?}  warnings ${warnings:-?}"
	grep -o 'Intercepted Dialog[^)]*)' "$run/stdout.log" 2>/dev/null | sort -u | sed 's/^/ /'

	comp="$run/Builds/Components/Foundation-$tok/Foundation.4dbase"
	lib="$(find "$comp" -name 'lib4d-arm64.dylib' 2>/dev/null | head -1)"
	ok=1
	[ "$stage" = "built" ] && [ "$errors" = "0" ] || { echo " FAILED: did not build"; ok=0; }
	if [ $ok = 1 ]; then
		[ -n "$lib" ] && [ "$(stat -f %m "$lib")" -ge "$started" ] || { echo " FAILED: no library built in this run"; ok=0; }
	fi
	if [ $ok = 1 ]; then
		codesign --verify --strict "$lib" 2>/dev/null && echo " library signed" || { echo " FAILED: library signature"; ok=0; }
	fi
	if [ $ok = 1 ]; then
		strings_f="$(find "$comp" -name InfoPlist.strings 2>/dev/null | head -1)"
		if [ -n "$strings_f" ] && grep -q "CFBundleVersion = \"$build_n\"" "$strings_f"; then
			echo " build $build_n ($build_h)"
		else
			echo " FAILED: build number not in the built component"; ok=0
		fi
	fi
	if [ $ok = 0 ]; then failed+=("$tok"); keep=1; continue; fi

	if [ $install = 1 ]; then
		dest="$repo/Builds/Components/Foundation-$tok"
		rm -rf "$dest" && mkdir -p "$dest" && ditto "$run/Builds/Components/Foundation-$tok" "$dest" && echo " installed in Builds/Components/Foundation-$tok"
	else
		echo " built at $comp"; keep=1
	fi

	if [ $run_tests = 1 ]; then
		t="$work/test$tok"; mkdir -p "$t"
		git -C "$repo" archive "$commit" Project Resources | tar -x -C "$t"
		local_components "$t"
		cat > "$t/Project/Sources/Methods/bbb_DELETE_Run.4dm" <<'EOF'
//%attributes = {"lang":"en"}
// Throwaway: headless unit tests (Release/Scripts/build-headless.sh)
var $r_o : Object

$r_o:=Compile project(New object("targets"; New collection))
File("/RESOURCES/bbb_compile.json").setText(JSON Stringify(New object("success"; $r_o.success)))
If ($r_o.success)
	Fnd_FCS_TestRunner(String(Current time); "{}")
End if
QUIT 4D
EOF
		perl -e 'alarm 420; exec @ARGV' "$app/Contents/MacOS/4D" --headless \
			--project="$t/Project/Foundation 6.4DProject" --data="$t/Data/data.4DD" --create-data \
			--startup-method=bbb_DELETE_Run > /dev/null 2>&1
		python3 -I - "$t/Resources/schedulerResult.json" <<'PY'
import json, sys
try:
    r = json.load(open(sys.argv[1], encoding='utf-8-sig'))
except Exception as e:
    print(' tests: no result', e); sys.exit(0)
print(' tests: passed', r.get('passed'), 'failed', r.get('failed'))
for m in r.get('methods', []) or []:
    for f in m.get('failures', []) or []:
        print('   FAIL', m.get('method'), str(f.get('message'))[:110])
    if m.get('error'):
        print('   ERROR', m.get('method'), str(m.get('error'))[:110])
PY
	fi
done

echo "== done $(date +%H:%M:%S)"
if [ ${#failed[@]} -gt 0 ]; then
	echo "FAILED: ${failed[*]}  (work folder kept: $work)"; exit 1
fi
[ $keep = 1 ] && echo "work folder kept: $work" || rm -rf "$work"
