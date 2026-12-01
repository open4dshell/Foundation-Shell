# Foundation — release process

Written 2026-08-11 for FND-5. **This document is the source of truth.** If a
script, a workflow or a 4D method disagrees with it, the document is right and
the code should be fixed. That convention is borrowed from the Native Object
Tools release system, which this is a simplified relative of.

Today the process is **manual**, run on this machine. It is written so that the
GitHub Actions workflow on the self-hosted runner implements these same steps
later, rather than replacing them with something different.

## The problem this exists to solve

None of the seven DMGs in `Builds/Installers/` can be traced to a commit. The
shipped `Foundation 20 LTS.2026-05-07.dmg` was built from an uncommitted working
copy — 702 shared methods against 697 on the branch tip at the time, with the
healed shared-flag state existing nowhere but that working copy. The file names
tell the same story: `Foundation 20.2026-04-26b LTS LTS.dmg`,
`…26c…`, `…260426…` — three attempts at one day's build, distinguished by a
letter someone typed.

**A release must be reconstructible from the repository alone.**

## Where the version lives

`Resources/InfoPlist.json`, key `CFBundleShortVersionString`. One place, and a
bare semantic version with no prefix:

```json
"CFBundleShortVersionString": "6.0.0-beta.1"
```

`__BuildComponent` runs `Fnd_FCS_BuildComponent` in a process of its own and shows
the built component on disk. `Fnd_FCS_BuildComponent` reads that
key. A version passed to `Fnd_FCS_BuildComponent` overrides it; nothing should.

The build derives the **target** from the 4D it runs on (`Application version`:
characters 1-2 the major version, character 3 the R number, `0` meaning LTS) and
rewrites `CFBundleGetInfoString` as `Foundation <version> (<label>), <date>`:

| Token | 4D | Label |
|---|---|---|
| `20L` | 20 LTS | `4D 20 LTS` |
| `20R` | 20 R (the final R, 20 R10) | `4D 20 R` |
| `21L` | 21 LTS | `4D 21 LTS` |
| `21R` | 21 R (latest) | `4D 21 R` |

Any other major version stops the build with a message. The target appears only
in that info string and in the artefact names: the built component sits in
`Builds/Components/Foundation-<token>/`, the same path every release so the DMG
Canvas documents can be scripted against it, and the artefacts are
`Foundation-<version>-<token>.dmg` (macOS, notarised and stapled) and
`Foundation-<version>-<token>.zip` (the same component, for Windows hosts; made
with `ditto --sequesterRsrc`, so the code signature travels with it: `Foundation.4DZ`
is signed as a flat file and that signature lives in extended attributes, which
ditto parks in `__MACOSX/`. Windows users can ignore that folder).

**Module versions.** Each module's `_Info("version")` changes only when something
substantial changes in it, never for a bug fix, so a stable module stays at 6.0
until 7.0. A module's minor bump means the next product release is at least that
minor: the product is never behind its highest module.

## Build settings

`Release/BuildSettings/` holds one `buildApp-<target>.4DSettings` per target
(`20L`, `20R`, `21L`, `21R`). `__BuildComponent` picks the one matching the
running 4D; if it is missing, nothing is built. They are copies of the local settings
with `BuildCompiled` set to `True`, because releases ship compiled components.

**A change to one is made to all four**, unless it is a difference recorded in
`BuildSettings/allowed-differences.txt` (one extended regular expression per
line, matched against a differing line; none yet). `Scripts/check-buildsettings.sh`
compares the four and exits non-zero, listing the differing lines, if they differ
otherwise. Run it before tagging.

## Remotes

Until 1 December 2026 development happens in a private repository with the
full history, and each beta is a **snapshot** of one tagged commit exported by
`Release/Scripts/stage.sh` into the public repository `open4dshell/Foundation-Shell`,
with `.staged-from` recording the source commit. From 1 December the public
repository is the development repository, from a fresh checkout, and the private
one becomes a read-only archive. Commit hashes quoted in these notes before that
date refer to the private history and are meaningless in the public repository;
refer to **tags** (`v6.0.0-beta.1`), which exist in both.

## Naming and tagging

Semantic versioning. Beta drops are `6.0.0-beta.1`, `-beta.2` and so on; 1
December 2026 ships `6.0.0`; fixes are `6.0.1`.

**One annotated tag per release**, `v<version>` (for example `v6.0.0-beta.1`),
pushed to both remotes. Every release ships **four** notarised DMGs from that one
commit, all carrying the same version: `20L`, `20R`, `21L`, `21R`.

Every target is built from the tagged commit with that target's 4D. Since beta.3
that is done **headless, from a `git archive` of the tag**, by
`Release/Scripts/build-headless.sh` (see step 5): nothing is opened in the f6
working tree, so the tree is not rewritten and 4D sessions holding f6 or FPS are
left alone. Building by opening f6 in each 4D in turn still works and is described
after it; it rewrites tracked files, so the tree is restored to the tag afterwards
and that churn is never committed.
`Release/Scripts/stage.sh` is only the `Foundation-Shell` snapshot export; what it
removes is listed, with reasons, in `exclusions.md`. Pointed at an empty folder it
writes a fresh export; pointed at the existing `Foundation-Shell` checkout (clean,
on `main`) it refreshes that checkout in place and leaves the changes staged, so a
further beta is: tag in `f6`, `stage.sh v<version> ../Foundation-Shell`, commit
`Foundation <version>`, tag, push. `stage-fps.sh` does the same for FPS, whose publish checkout is `../Foundation-Product-Sales`.

The older `release/foundation-20/…` and `release/foundation-21/…` tags, and
`20-LTS.0`, stay as history. They are not extended.

## Signing takes as long as it takes

**Budget tens of minutes for the signing stage, and do not interrupt it.** It is
not hung.

4D shells out to `app_sign_pack_notarize.sh`, inside the 4D application bundle.
Its `sign_recursive` walks the built component and runs, for every file except
images:

```
codesign --force --verbose --timestamp --options runtime --entitlements … --sign … "$item"
```

`--timestamp` is a network round trip to Apple per file, so the duration scales
with the **number of files**, not the size of the bundle. A single request
measured 0.47s here; a few thousand files is the rest of the arithmetic.

Observed 2026-08-13: compilation ran 17:37:45 to 17:47:56, both targets built and
copied, then eleven minutes on "Signing application(s)" before it was stopped.

Three things that made this hard to read, worth knowing before diagnosing it
again:

* **The 4D process shows 97% of one core and nothing appears on disk.** Sampling
  it puts every sample in 4D's own `SignApplication` — that is 4D waiting on the
  script, not doing the work.
* **Searching the process list for `codesign` can come up empty.** The work is
  done by short-lived children of a shell script whose name matches none of the
  obvious searches. Look for `app_sign_pack_notarize.sh`.
* **`Data/Logs/buildApp.log.xml` is the record.** It names the exact command 4D
  launched, with its arguments, and a stopped signing appears there as
  `SIGNATURE_GENERATION_ABORTED`, code 44. Read it before inferring anything from
  process state.

None of this is a macOS or Xcode fault — that was the first hypothesis on the day
and the log disproved it. On 2026-08-13 the host was macOS 27.0 seed build
26A5406e with Command Line Tools 27.0.0 and clang 21.0.0, and the toolchain was
not involved at all.

A build stopped at the signing stage also leaves the documentation half
regenerated — see step 7.

## The procedure, by hand

The beta is built by hand. The tag-driven runner (below) follows it.

1. **Working tree clean.** `git status --porcelain` must be empty.
2. **Set the version** in `Resources/InfoPlist.json` and commit. Drain
   `NOTES-PENDING.md` into `UPGRADING.md` and write the `releases.md` entry's
   unchanged parts now; commit.
3. **Tag**: `git tag -a v<version> -m "Foundation <version>"` on that commit.
   Do not push it until the builds have succeeded.
4. **Check the build settings**: `Release/Scripts/check-buildsettings.sh`.
5. **Build the four targets, headless:**

   ```
   Release/Scripts/build-headless.sh v<version> --test
   ```

   For each target it exports the tag into a fresh folder, runs that target's 4D
   headless to compile and build (`Fnd_FCS_BuildComponent`, which signs), checks
   for 0 compile errors, a library built in that run and a valid signature on it,
   copies the component to `Builds/Components/Foundation-<target>/`, and with
   `--test` runs the unit tests. About half a minute a target. Name targets to
   build fewer (`… 20L 21R`); `--no-install` leaves `Builds/Components` alone.
   A headless run always fails three `Test_Fnd_Wnd` window checks and stops
   `Test_Fnd_Nav` on `Storage.font`; anything else is a real failure. Then go to
   step 5.5 to package. The script's header lists what else to expect.

   **Or, by hand, for each target** (20L, 20R, 21L, 21R), in that target's 4D.
   This is the route to use when the headless one fails and you need to see why.
   Before each build, HEAD is the release tag and `git status --porcelain` is empty.
   1. Open `Project/Foundation 6.4DProject` in f6 with that target's 4D, making
      sure no other 4D holds it. The declaration form is frozen at build time,
      so the holder decides it.
   2. Compile check: 0 errors. Warnings are not a gate.
   3. Run the unit tests, `Fnd_Test_@` and `Test_Fnd_@`, all passing.
   4. Run `__BuildComponent`. It uses
      `Release/BuildSettings/buildApp-<target>.4DSettings` and brackets
      `BUILD APPLICATION` with two documentation passes; a build stopped in
      between leaves the private-method Markdown deleted, and
      `Fnd_FCS_WriteDocumentation(""; True; False)` recovers it. The output is
      `Builds/Components/Foundation-<target>/`.
   5. **Package** (step 5.5; after the targets you need are built, by either
      route; it can run for all four at once):
      `Release/Scripts/package.sh <version> [--dry-run] [targets]`.
      It checks the component's signature and the version, then makes, signs,
      notarises and staples `Builds/Installers/Foundation-<version>-<token>.dmg`
      from `Release/Templates/`, zips the same component as
      `Foundation-<version>-<token>.zip` for Windows hosts, checks the signature
      survived, and writes `Foundation-<version>-checksums.txt` for both.
      A DMG that fails `stapler validate` or `spctl` is deleted and the run stops
      there; targets already packaged keep their DMG and ZIP, but no checksums
      file is written, so rerun `package.sh` for the failed targets alone; that
      rewrites the checksums file for every target present.
      Notarisation uploads to Apple and takes minutes. `--dry-run` prints the
      commands without running them. It uses the DMG Canvas documents in
      `Builds/DMG Canvas Scripts/` where they exist, so their saved signing and
      notarisation settings apply and nothing else is needed. Only without them
      does it fall back to the scrubbed `Release/Templates/` copies, which need
      `Release/notary.local` (see `notary.local.example`) and the password in the
      keychain item `Foundation-Notary`.
   6. Quit 4D, then `git restore .` before the next target.

   Opening and building rewrite tracked files: `InfoPlist.json` and
   `InfoPlist.strings` (label and date), the seven variadic declaration blocks
   (toggled per 4D version) and the `Documentation/Methods` passes. After the last
   build, `git restore .` returns the tree to the tag. That churn is never
   committed.
6. **Push the tag** to both remotes, once all four builds exist.
7. **Record** the release in `releases.md`: one entry, four artefacts, four
   SHA-256s, the 4D build used for each, and anything unusual.
8. **Write the upgrade notes** in `UPGRADING.md`. Written from the commit range,
   while the reasoning is still recoverable. A release with nothing to say still
   gets a section saying so. **Drain `NOTES-PENDING.md` first**: an item leaves
   it only when it has landed in `UPGRADING.md`.
9. **Restore the tree.** `git restore .` if not already done; none of the build churn is committed.

Steps 1, 5.1, 5.2, 5.3, 7 and 8 are the ones that were missing.

## The FPS demo

Foundation Product Sales (FPS) is the demo database and ships as **its own
repository**, `open4dshell/Foundation-Product-Sales`, not in `Foundation-Shell`
(`exclusions.md` strips `FPS/`). `f6/FPS` stays the development and test host.
The repository's publish checkout is on the volume, on `main`; nothing is
written to it except by this script.

Refresh it from the release commit:

```
Release/Scripts/stage-fps.sh v<version> <fps-checkout>
```

FPS ships **without Foundation** (ruled 2026-12-01): the developer downloads the
component for their 4D and puts it in `Components/`, as the FPS README and
`Components/Where is Foundation.txt` say. The checkout's `.gitignore` keeps
`**/Foundation.4dbase/*` out of the repository.

The script refuses unless `<fps-checkout>` is a clean git repository on `main`.
It replaces everything except `.git`, `.gitignore` and `.gitattributes` with
`git archive <commit>:FPS`, removes what `fps-exclusions.md` lists (reasons are
there), restores the checkout's tracked `Components/` (the note), and stages the
result. A `Foundation.4dbase` you had placed in the checkout to try it is
deleted with everything else. It does not commit or push: read
`git status --short`, commit with the suggested message, and push by hand. Its
optional third argument, a built component folder, bundles that component and
is not used. The `Hide …` component folders are untracked in `f6` and are not
exported.

## What the runner changes, and what it does not

The iMac Pro running a self-hosted GitHub Actions runner removes step 1
entirely: CI checks out a tag, so **the tree is clean by construction** and a
dirty-tree guard becomes unnecessary rather than merely automated. It also fixes
step 4, since nothing else is running there.

Everything else stays as written. The workflow should write a sentinel file per
stage so a failure is attributable to a stage rather than to "the build broke",
which is how the Native Object Tools workflow does it.

Not yet decided: whether the runner builds both branches on one machine with two
4D versions installed, or whether that is a later refinement.

## What Foundation does not need from the Native Object Tools system

That system is considerably larger, and most of its size is in things Foundation
has no equivalent of:

* no `Echidna` → `Koala` → `Platypus` branch generation
* no Renamer, and no dual API variants — Foundation ships one naming style
* four targets (two lines, each LTS and R) rather than three versions

What transfers near-verbatim: `notarise.sh`, the "check 4D is not already
running" guard, per-version `buildApp-<ver>.4DSettings`, the `.dmgcanvas`
template, the sentinel-per-stage pattern, and this document's standing as
canonical.

## Setting up the runner — outstanding

The build machine is an iMac Pro elsewhere on the home network, not this one.
Required, and none of it done yet:

* GitHub Actions self-hosted runner registered against the GitHub mirror
* 4D 20 LTS, 20 R10, 21 LTS and 21 R installed
* signing identity and a notarisation profile in a keychain the runner can unlock
* DMG Canvas, if the template route is kept
* a decision on where the runner checks out from once the public repository is the development one

Manual releases are sufficient until this exists. Planning it now costs nothing
and means the manual steps above were written once, not twice.
