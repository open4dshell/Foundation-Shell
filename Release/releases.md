# Foundation — release record

One entry per release, newest first. From `v6.0.0-beta.1` an entry lists all four artefacts; earlier entries (below the template) are one per artefact. See `README.md` for the procedure.

## Entry template

```
## `v<version>`

- **Commit:** <hash> (the tagged commit; a Foundation-Shell snapshot records it in `.staged-from`)
- **Tagged:** <date>

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-<version>-20L.dmg` | `<sha256>` | 4D 20.9 (build …) |
| 20R | `Foundation-<version>-20R.dmg` | `<sha256>` | 4D 20 R10 (build …) |
| 21L | `Foundation-<version>-21L.dmg` | `<sha256>` | 4D 21.x (build …) |
| 21R | `Foundation-<version>-21R.dmg` | `<sha256>` | 4D 21 R… (build …) |

All four are code signed and notarised. Each target also ships as
`Foundation-<version>-<token>.zip`, the same component for Windows hosts; its
SHA-256 is in `Foundation-<version>-checksums.txt`.

Unusual:

- …
```

## `v6.1.0-beta.1`

- **Commit:** `14fc369`, build 76 (`14fc3696`)
- **Tagged:** 2026-12-12

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.1.0-beta.1-20L.dmg` | `8214e32ad7ea4a393b06cef4286be2694a0d9f063276199aa5d8343dafda015f` | 4D 20.9 (build 20.102100) |
| 20L | `Foundation-6.1.0-beta.1-20L.zip` | `71d76d0c61bb62d2f9764547ea6bf08c51cdfc69b1a86920fbda728f51ca6cbe` | same build |
| 20R | `Foundation-6.1.0-beta.1-20R.dmg` | `b2b9d8117d86a7a1ce0c926039483431b4a404f79f0f06fc5c8a9ca7e967da63` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.1.0-beta.1-20R.zip` | `79296dee5c7c22a2e18c2b5cef53a9b87d79a6bd6948ba3c062f91b249338e13` | same build |
| 21L | `Foundation-6.1.0-beta.1-21L.dmg` | `0a17b2a65d514823245c89e7fc8d232582fb426e5a098fdac8c6afc4509ca2e1` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.1.0-beta.1-21L.zip` | `f85ecb5b0c0a9100adc3ef34447cb6c5cf357a5856bd804c72eaf63f2fd8158e` | same build |
| 21R | `Foundation-6.1.0-beta.1-21R.dmg` | `8d5fc276cd7704f7b0801f25706d509ac7670d3f43976c036d1776da418c4322` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.1.0-beta.1-21R.zip` | `0982acf25c87cff858af32ac5e962b67cf63a1eff20665fdb01b40ef03d65b55` | same build |

All four are code signed and notarised. Each target also ships as
`Foundation-6.1.0-beta.1-<token>.zip`, the same component for Windows hosts; its
SHA-256 is in `Foundation-6.1.0-beta.1-checksums.txt`.

Unusual:

- **Unit tests at the tag, headless:** 2484 passed on 20.9, 20 R10 and 21.2, 2471 on 21 R4 (the same 13-test gap as 6.0.0); 0 failed. Compile 0 errors; 12 warnings on 20.9, 19 elsewhere. The 20 R10 and 21.2 builds logged an intercepted 4D dialog (on 21.2, the offer to import components 4D used to include); neither stopped the build.

- **The first release from the public repository's own history**, and the first with a
  build number (FND-137): the commit count of the tagged commit, counted from the 6.0.0
  snapshot, stamped into each export by `build-headless.sh`.
- **The first with `USAGE-NOTES.md`**, notes for the people using a host application.
  It is not yet in the DMGs; it is attached to the GitHub release instead.
- **A beta, published but not announced.** From 6.1 only a final release is announced.
- Module versions: `Fnd_Tlbr` and `Fnd_Out` raised to 6.1; the rest stay at 6.0.

## `v6.0.0`

- **Commit:** `d6f3d0c`, this repository's one 6.0.0 commit; the development history before it is private
- **Tagged:** 2026-12-01

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.0.0-20L.dmg` | `5f9245a596801381cf39ec2412e6b303bdf6a784e10fce819299f4fdf114aa81` | 4D 20.9 (build 20.102100) |
| 20L | `Foundation-6.0.0-20L.zip` | `f412e92c0eab967e43e07df710bd906f8fecc34de24b8a0b647bac60ea62465b` | same build |
| 20R | `Foundation-6.0.0-20R.dmg` | `bfe4cb467bc592bc6f3067c2101e8646368887890dabf90a644ef0f8736c2298` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.0.0-20R.zip` | `a8ae832df7507a6fcf11ad767502b2c61d621d7fdcbe3382acce24057211a0ac` | same build |
| 21L | `Foundation-6.0.0-21L.dmg` | `d92571421071e8ea2972756b1131a96af01d4888c6e00bee5a24d9b8625ab2fe` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.0.0-21L.zip` | `777729e9e53bec524fa147efc8ffc54a76a984c56dc0ebdc747aaf7a9ee67f1d` | same build |
| 21R | `Foundation-6.0.0-21R.dmg` | `38ff42560f1437d968f678e7b6681288fb76722fe2159bff04f2820894337d67` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.0.0-21R.zip` | `3ae0d8b43fd446b642cdd4ac7751aa7914c0b57d06a692fc24d124b5bcb4487c` | same build |

All four are code signed and notarised. Each target also ships as
`Foundation-6.0.0-<token>.zip`, the same component for Windows hosts; its
SHA-256 is in `Foundation-6.0.0-checksums.txt`.

Unusual:

- **Re-tagged the same day after a final sweep.** The tag first stood on an earlier commit and those
  files were notarised, then withdrawn before anyone had them: 24 methods were deleted (the 17
  flagged `_DeleteMe`, scratch methods, and private methods nothing called), the project Trash
  emptied, and the snapshot's exclusions widened. No shared method a host uses was removed.
  Built, tested and packaged again from the new tag.
- **The first full release, and the public one.** rc.2 was never published: 6.0.0 is that
  work once its hand tests passed. It is the release
  `open4dshell/Foundation-Shell` is made public with, as a one-commit snapshot.
- **Built headless from a `git archive`**, one export per target, as before. From this release
  `build-headless.sh` gives each 4D 21 export the `4D Progress` that sits in the `Components`
  folder beside that 4D, and an empty `dependencies.json`, instead of letting 4D look its
  components up on GitHub: on 1 December the anonymous GitHub API limit (60 requests an hour)
  ran out after about a dozen runs and 21 R stopped compiling. The repository's own
  `dependencies.json` is unchanged.
- **Unit tests, headless and interpreted, run with no failures for the first time:**
  `Test_Fnd_Wnd` now skips its window checks when no window can open, and
  `Fnd_Nav_WindowWidth` no longer stops on an empty `Storage.font`. Before the tag:
  2388 passed on 20.9, 20 R10 and 21.2, 2375 on 21 R4; the `changes.json`
  entry adds two.
- **Tested by hand** (Wayne, 30 November and 1 December): the hook review window in 4DToday
  upgraded from rc.1 (A1); FND-126 in 4DToday (A2); FPS, interpreted, on 4D 20.9 with a
  compiled 20L build (A3), including included lists, Option with Find, and every FPS hook
  taken through the review window.
- **Not tried:** included lists (Fnd_Incl) under `MODIFY RECORD`, documented as the `DIALOG`
  route only; 20 R10, 21.2 and 21 R4 by hand.

## `v6.0.0-rc.1`

- **Commit:** in the private development history; the tag is the reference
- **Tagged:** 2026-11-28, a re-issue. The tag first stood on an earlier commit (2026-11-26); see Unusual.

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.0.0-rc.1-20L.dmg` | `9f7e1b487f008a721d363a5f7bc57a7eae3821d391971ffe57b44ab4af665e7b` | 4D 20.9 (build 20.102100) |
| 20L | `Foundation-6.0.0-rc.1-20L.zip` | `0758f25a8a1c023304e0aeb8991f8e5cb92f5f2653b0d6af69e0a6ad8c962ba1` | same build |
| 20R | `Foundation-6.0.0-rc.1-20R.dmg` | `ce74d513ccb1e3e228ff27a6a6a722b467a35ce016ea979e6bd702f0332edf4c` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.0.0-rc.1-20R.zip` | `361bc65ab2c5fcbd312e02ad39bfc3ecf400ba51820bdada66f939ac591b8121` | same build |
| 21L | `Foundation-6.0.0-rc.1-21L.dmg` | `ac9668da6fb44eb19465aa83479fac0e3c4fee9b3eccb4c8eaaed0a6c0d59637` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.0.0-rc.1-21L.zip` | `aee5713d568b4fe3bdee00615fcbbab18a945385bd8e99272ce4e013c288c43f` | same build |
| 21R | `Foundation-6.0.0-rc.1-21R.dmg` | `c489e0ac530a7f27f3be27f31667089eedd729a0c7e06825aafce40f888fc7da` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.0.0-rc.1-21R.zip` | `d9ce6d63971013087e2bbb817ed4d3f66c0503994c40acacc57b2fc5a5e2446e` | same build |

All four are code signed and notarised (`spctl`: Notarized Developer ID); the 20L component
is flat, as before, so only its dylib carries the signature.

Unusual:

- **Re-issued.** The files of 26 November, built from that first commit, did not open a record in its
  own window once Foundation was compiled: a second check for the input form, made in the new
  process, failed although the form exists. The check is removed; its cause was not found. The
  re-issue also carries what was merged in the two days between: `Fnd_Hook_IO_OnValidate`, the
  opt-in `DIALOG` route (`Fnd_IO_UseDialog`), the On Validate converter and the sanity check,
  the hook comparison in a window of its own, the list window told of saved records with
  `CALL FORM`, and `Fnd_IO_DisplayRecord` taking an options object. `UPGRADING.md` marks each
  *(28 November)*. The first files are kept in `Builds/Installers/superseded-2026-11-28-rc1-first`;
  their hashes are in the private history.
- **Built from a commit just before the tag.** The commits between change `Release/UPGRADING.md`,
  an agent note and FPS only (its start-up hook, the Products and Contacts form methods, the
  Products input form, `Fnd_Hook_IO_InputFormMethod`, and a catalog rewritten by opening FPS in
  21 R4); nothing under Foundation's own `Project/` or `Resources/` differs, so the components
  are what the tagged commit would build.
- **Built headless from a `git archive`**, one export per target, as before: 0 errors on each
  (warnings 14 on 20.9, 19 on the others). Each library was checked for a method new in the
  re-issue and for its signature before packaging. Packaged with `package.sh` for all four
  targets in one run.
- **Unit tests, headless and interpreted:** 2234 passed on 20.9, 20 R10 and 21.2, 2221 on
  21 R4. `Test_Fnd_Date` skips its early-date round trips on 21 R by design, which accounted
  for a gap of 11 on 26 November; the gap is now 13 and the other two were not traced. On every
  target the only failures are the three `Test_Fnd_Wnd` window checks, which need windows a
  headless run cannot open, and `Test_Fnd_Nav` stops on `Storage.font`, which a headless start
  never sets.
- **Tested by hand, compiled, in a compiled FPS** (Wayne, 28 November): on 4D 20.9 with the
  `DIALOG` route on for every table, and on 21 R4 with it off. Found: an `Fnd_Out` list does
  not select the record last viewed when a record is shown in the list's own window (FND-129,
  not new, left for after 6.0).
- **Not tried:** mandatory fields and entry filters under the `DIALOG` route; 20 R10 and 21.2
  by hand.
- **The throwaway build method is in the compiled code.** `bbb_DELETE_Build`, which the
  headless export adds to drive the build, is compiled into each component's library (private
  and invisible; no source ships). To be kept out at 6.0.
- **Dropbox folder** `4D/Foundation/6.0.0-RC`; link in `Release/Links/Foundation-6.0.0-rc.1-folder.txt`.

## `v6.0.0-beta.4`

- **Commit:** in the private development history; the tag is the reference
- **Tagged:** 2026-11-22

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.0.0-beta.4-20L.dmg` | `8cfebd3b15468d9e8e650f8a8d7a6b0a1ed54e8db7d8dc93cf8310223fd63c2c` | 4D 20.9 (build 20.102100) |
| 20L | `Foundation-6.0.0-beta.4-20L.zip` | `b921f2cb15b901c4275b3f66f8ae262f355145ba1834e6a0655c60ab498102e2` | same build |
| 20R | `Foundation-6.0.0-beta.4-20R.dmg` | `c4cf2b89fc18aff4744a4c798bd71ffd514cc879041c758da82114f9bd47e5d0` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.0.0-beta.4-20R.zip` | `ca70a295866144c9afd4a526ecf169f902b58624e45a5f16abba71c25f76d0e7` | same build |
| 21L | `Foundation-6.0.0-beta.4-21L.dmg` | `2c994b8fe07bdd67c47a46e6ba6f9e36c0aacd1add8ccedebe4bd3db3ea7a95c` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.0.0-beta.4-21L.zip` | `a95d5ab51c1f40e3ee22ab224c5252baf51a96cfb241765e6ff85fcc0419a3dd` | same build |
| 21R | `Foundation-6.0.0-beta.4-21R.dmg` | `c3bece4343cfd128003a60e31aee7b2e03980ea5cdbdfd23ce1de350ed743ba8` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.0.0-beta.4-21R.zip` | `1ae805d87f6c2e2e0b60a0a22c170c943377fa12be03fbe6edf514189aec2b6f` | same build |

All four are code signed and notarised, and each ships as a ZIP as well, for
Windows hosts (SHA-256s in `Foundation-6.0.0-beta.4-checksums.txt`).

Private beta, 22 November 2026, the last before 6.0.0. Each target was built headless
(`4D --headless`) from a `git archive` of the tag. Changes:

- **Host forms and pictures.** The installer copies the five host forms into a host that
  lacks them, with their pictures in one folder, `Resources/Foundation`; a missing form opens
  the installer at start-up; forms and pictures that differ from Foundation's are listed as
  superseded or edited (FND-106, FND-108).
- **Start-up notice.** A new release announces itself once to the developer of an interpreted
  host, with what has changed (FND-108).
- **Table upgrades.** Tables Foundation creates have a primary key and are journaled; the
  installer upgrades those made by an earlier version (FND-88).
- **Process variables.** Sort, Find and Modify Records hold their state on `Fnd.<Mod>` and
  their dialogs bind to `Form`; the input form's buttons and the Find and Sort radio buttons
  are off process variables (FND-103, continuing after 6.0).
- **List window.** Configuration under `Resources/Foundation/Fnd_Out`; Save in the Layout menu
  saves any kind of layout, Standard included; the list refreshes when its window is
  activated; the Sort dialog sorts and remembers.
- **Dark mode.** Retina and dark pictures on the record-navigation and calendar buttons;
  navigation palette and calendar readable in a dark host (FND-97). The list window is not
  yet (FND-112).
- **Logging.** The clipboard is no longer overwritten; entries logged during shutdown are
  dropped (FND-26).

Tested before release in Foundation Product Sales on 4D 20.9: interpreted, compiled, and
compiled client-server with a Mac and a Windows 11 client. Not tested before release: the
20 R, 21 LTS and 21 R builds in a host (testing week, 23 to 28 November).

## `v6.0.0-beta.3`

- **Commit:** in the private development history; the tag is the reference
- **Tagged:** 2026-11-15

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.0.0-beta.3-20L.dmg` | `778d4656ce55cafcd0e8dfa692bd9ad27624190e203e4f5b6ac5d68bcbdad1d5` | 4D 20.9 (build 20.102100) |
| 20L | `Foundation-6.0.0-beta.3-20L.zip` | `f5335ae14d817dde8a7cf2bec852cde9da1f694e1181ad4eb4dae122514db48c` | same build |
| 20R | `Foundation-6.0.0-beta.3-20R.dmg` | `c97ed03165e3af620bc60f2d0a463ac138e77740ee0cf8e6ddaeb8c09035f907` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.0.0-beta.3-20R.zip` | `98df4a72de4ff32558b846f6c6e1f0dfae089fa5809140461a06cbb440923bff` | same build |
| 21L | `Foundation-6.0.0-beta.3-21L.dmg` | `8c8cc5b3c3157be7bfd96c23fcb8df88e53df93c6c14fae06487ae45f4a810d0` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.0.0-beta.3-21L.zip` | `0bad0f59830c0b8dd9b47cd965405fd10c349828fdb3274b5999deb05b42f47c` | same build |
| 21R | `Foundation-6.0.0-beta.3-21R.dmg` | `63b50697847b6ec5ece9b92af33ba5ea5ee12f4717d9914a7e9a552add26eb2a` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.0.0-beta.3-21R.zip` | `202d199a9c330e60b85b761ab966db4966f1ad5194ec30f82a15cc66df34de7f` | same build |

All four are code signed and notarised, and each ships as a ZIP as well, for
Windows hosts (SHA-256s in `Foundation-6.0.0-beta.3-checksums.txt`).

Private beta, 15 November 2026. Each target was built headless (`4D --headless`) from a
`git archive` of the tag rather than from the f6 working tree; the build itself is the same
`__BuildComponent`. The DMGs now carry `Installing Foundation.pdf` beside the component. Changes:

- **Installer.** Foundation adds nothing to a host unasked: an interpreted host is shown the
  installer dialog, which lists the tables and methods it will add; `Fnd_Shell_Installer` is new
  and shared. Cancel adds nothing; a compiled host is never changed (FND-105).
- **Interprocess variables.** 376 reduced to 7, all in Fnd_Dict, which waits for the KVP port;
  module state is on `Storage.Fnd.<Mod>` and `Fnd.<Mod>` (FND-35).
- **Form objects by name.** 269 process variables behind form objects removed; the input form's
  Save and Cancel buttons now take Foundation's localized titles (FND-103, continuing in beta.4).
- **Fnd_Dlg.** Click-to-copy in alert, confirm and request dialogs, behind
  `Fnd_Dlg_SetClickToCopy` (FND-95); the alert icon is found when the host sets an alternative
  picture path (FND-101).
- **Fnd_Pref.** Preference names are matched case-insensitively again (FND-104).
- **Fnd_Out.** The list's entity selection carries an ORDA optimization context.
- **Removed.** Ten shared methods, all retired or no-ops; replacements in `UPGRADING.md`.

See `UPGRADING.md` for what a host must do.

## `v6.0.0-beta.2`

- **Commit:** in the private development history; the tag is the reference
- **Tagged:** 2026-11-08

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.0.0-beta.2-20L.dmg` | `5e323161bdc47d10208054fb32719712401fe70f97220d76de0d97f219d15581` | 4D 20.9 (build 20.102100) |
| 20L | `Foundation-6.0.0-beta.2-20L.zip` | `02aff87e3e542a6773378c57e90ae2622a3cc75a65c738ce37953f9501d726ef` | same build |
| 20R | `Foundation-6.0.0-beta.2-20R.dmg` | `55d50b98979fa3f9babf37e9da73126cf5da6b351fd239391a47df7e4293bc2d` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.0.0-beta.2-20R.zip` | `780f4d8532bc18120615f2c5683e14e00390a9da0a02ee83779c82fac878c9c9` | same build |
| 21L | `Foundation-6.0.0-beta.2-21L.dmg` | `bfa76df3a57dc921a38d4faaded90e74eff7567cae8d3d53f8caf33ef5da5031` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.0.0-beta.2-21L.zip` | `b3b7c3f53d3428dc82d4064d8c02c7a65ad3ef8a7e2fb760274c20663e5d9700` | same build |
| 21R | `Foundation-6.0.0-beta.2-21R.dmg` | `70ccb16b3c3debd21879570f792e11c8cc76d99a5172e26569380ab0791170a5` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.0.0-beta.2-21R.zip` | `9c739f0150d427bef41fa9ce7e0efbac80fec470898045a336d5d492d5cbb91b` | same build |

All four are code signed and notarised, and each ships as a ZIP as well, for
Windows hosts (SHA-256s in `Foundation-6.0.0-beta.2-checksums.txt`).

Private beta, 8 November 2026. Changes:

- **Fnd_Wnd.** Interprocess state moved to a window registry in `Storage.Fnd.Wnd` and process state to `Fnd.Wnd`; the Window menu is built from the registry, one item per window; Close All reaches every closeable window; `Fnd_Wnd_Register`, `Unregister`, `Windows` and `CloseWindow` are new and shared (FND-54).
- **Fnd_Out.** Optional search box in the list window, whose grey hint names the fields it searches and whose tip lists them all; developers can name each searched field and replace the hint and tip (FND-81); the menu and toolbar follow what the list shows after a search. Users can pick the list's font in View Options, and a font for a single column in Advanced (FND-82). `Fnd_Out_AddToSelection` no longer raises error 1600 on a stray call.
- **Fnd_Date.** `Fnd_Date_DateAndTimeToISO` builds its text from the date's parts, because 4D 21 R4 and 21 R5 return zeros from `String(date; ISO date)` for dates up to 1 January 1900. This was the cause of the 13 `Test_Fnd_Date` failures recorded at beta.1, which that entry put down to a disagreement on `0000-00-00T00:00:00`.
- **Fnd_Dlg.** The click-to-copy prototype no longer repeats the heading (FND-95); the feature itself awaits its rewrite.
- **Credits.** The About box credits the incorporated components and further contributors; Fnd_FCS tooling documented; Cannon Smith's modules acknowledged.
- **Release tooling.** `package.sh` treats a failed notarisation gate and an empty keychain password as fatal and deletes a rejected DMG (FND-98, FND-99, FND-100); `stage.sh` refreshes an existing checkout in place.
- **Tests.** The four stale `Test_Fnd_Out` layout-popup expectations follow `Manage Layouts…`; the search box's logic has tests, which found that `Fnd_Out_SearchDate` did not read a bare ISO date (fixed).

See `UPGRADING.md` for what a host must do.

Unusual:

- **Built in `f6`**, as for beta.1: each 4D opened the project in turn and the watcher ran the compile check, the unit tests and `__BuildComponent`; the 4D was then quit and the build's rewrites (InfoPlist, declaration blocks, `Documentation/Methods`) discarded with `git restore .` and `git clean`. About a minute per target; `package.sh` took four minutes for all eight artefacts.
- **The tag did not move.** The tagged commit is the last of the beta.2 work.
- **Unit tests at the tag:** 1659 passed on 20.9, 20 R10 and 21.2, 1648 on 21 R4; the one failure everywhere is `Test_Fnd_Log_Assert`'s deliberate one. The 13 21 R date failures of beta.1 are gone (`Fnd_Date` fix above).
- **The repository's `Documentation/Methods` is behind the code:** the build's documentation pass added 21 pages (the new `Fnd_Out_Search*` and font methods among them) and changed others, all discarded as build churn. The public documentation in `Builds/Docs/Foundation-6.0.0-beta.2/` comes from the build and is complete.

## `v6.0.0-beta.1`

- **Commit:** in the private development history; the tag is the reference
- **Tagged:** 2026-11-01

| Target | Artefact | SHA-256 | Built on |
|---|---|---|---|
| 20L | `Foundation-6.0.0-beta.1-20L.dmg` | `93e1b7008dcff15659da034d22f2a65ea62cfba67e20904080c4b8591737d005` | 4D 20.9 (build 20.102090) |
| 20L | `Foundation-6.0.0-beta.1-20L.zip` | `c4017739c7ef5e47d4c1864214c617f24bbda7c4946eca8f8fc1ca54510dbfc6` | same build |
| 20R | `Foundation-6.0.0-beta.1-20R.dmg` | `e0e015a07883d5a2143affa2541b4f05ddd2a5bf13a0dbe70e3356b86c7f688a` | 4D 20 R10 (build 20R10.100310) |
| 20R | `Foundation-6.0.0-beta.1-20R.zip` | `943e21d1ecdeac58e11a57150035f54431cd5df4e5fd604edd374e7524a60ddf` | same build |
| 21L | `Foundation-6.0.0-beta.1-21L.dmg` | `a03672383ab9a70f10f2c3fcab1f8395c36e6219ca700a9f2180b9667755c924` | 4D 21.2 (build 21.100639) |
| 21L | `Foundation-6.0.0-beta.1-21L.zip` | `c6d82326badb042aac843ed655f69ee1f7e1d7f1b2a90eca56fc0b7e1204134f` | same build |
| 21R | `Foundation-6.0.0-beta.1-21R.dmg` | `458d9171336e2cd29d4ad10dd9105c5db8b2ea1e492c6a8172609878cb7c35dd` | 4D 21 R4 (build 21R4.100185) |
| 21R | `Foundation-6.0.0-beta.1-21R.zip` | `dcc4883b2287dcb36e1997da1db7ce3eb4065b0ee2ad01118a2ed460d3f4fe52` | same build |

All four are code signed and notarised, and each ships as a ZIP as well, for
Windows hosts (SHA-256s in `Foundation-6.0.0-beta.1-checksums.txt`).

Private beta, 1 November 2026. Released under the MIT licence. Changes:

- **Versioning.** `6.0.0-beta.1`, set in `Resources/InfoPlist.json` only, with four targets (20L, 20R, 21L, 21R) built from one commit (FND-5). The floor is 4D 20 LTS.
- **Licensing.** Foundation's own licence enforcement is removed (FND-60, FND-61, FND-62). Fnd_Reg remains as a feature for licensing the host's application, and now offers to create its `[Fnd_Reg]` table (FND-85, FND-86, FND-87, FND-90, FND-93, FND-94).
- **About box.** Credits Dave Batton and Walt Nelson, with a Foundation Licence (MIT) tab (FND-59).
- **Fnd_Loc.** No longer hangs on a missing `Fnd_Host_ListToArray` hook; it names the hook (FND-39). German's language code is `DE`.
- **Classes.** `cs.fnd.wnd` is no longer published (FND-44).
- **Logging.** The standalone Logging component is removed; Foundation records through `Fnd_Log` (FND-96).
- **Fnd_Dlg.** The module keeps its state in `Fnd.Dlg` (per process) and `Storage.Fnd.Dlg` (shared); its 39 process and interprocess variables and `Compiler_Fnd_Dlg` are gone. `Fnd_Dlg_SetIcon` treats any value other than Warn or Stop as Note (FND-35).
- **Images.** Duplicate and unused images left `Resources/`; the component icon is 256 px (FND-92). `Fnd_Find_GetDistinctAttributes`, `2` and `3`, a 2017 stub and its dead callers, moved to the Project Trash.
- **Credits.** Foundation dates from 1993; the licence, credits and Info.plist copyright say so.
- **Windows.** Each target also ships as a ZIP of the same component.
- **Headers.** Development history dated 2026-08-01 to 2026-11-01 is one line per method; the detail is in the development repository's history, which the public repository does not carry; see the maintainer for the record.

See `UPGRADING.md` for what a host must do.

Unusual:
- **Built in `f6`, not a staged copy**, each 4D opening the project in turn and `__BuildComponent` choosing `Release/BuildSettings/buildApp-<target>.4DSettings`; the files each build rewrote were discarded with `git restore .` between targets. Driven unattended through the compile-check watcher's test action; a build took about one to three minutes per target, the signing stage included, because the HTML help no longer sits in `Resources`.
- **The tag moved four times on release day** as the build tooling lost its alerts and the inline documentation pass learned to clear the folder first; every artefact comes from the final commit.
- **20L has no `Contents/` folder.** 4D 20 LTS builds a flat `.4dbase`, so only `Libraries/lib4d-arm64.dylib` carries the Developer ID signature; the other three are signed bundles.
- **Compile-check version codes** reported by the watcher: 20.9 → `2009`, 20 R10 → `20A0`, 21.2 → `2102`, 21 R4 → `2140`.
- **Unit tests at the tag:** 1430 passed, 5 failed on 20 and 21 LTS (four `Test_Fnd_Out` layout-menu expectations stale since FND-80, and `Test_Fnd_Log_Assert`'s deliberate failure); on 21 R4 a further 13 `Test_Fnd_Date` assertions fail where `Fnd_Date_ISOtoDate` and 4D's `Date()` disagree on `0000-00-00T00:00:00`, a 21 R behaviour to examine after the beta.

## Earlier releases (one entry per artefact)

## `release/foundation-21/21-R4.2026-10-16`

- **Artefact:** `Foundation 21 R4.2026-10-16.dmg` — code signed, notarised
- **SHA-256:** `32bdfb5a3902854453415702378ea7f41b2c19596ca06d0ce94348b06f72460a`
- **Built on:** 4D 21 R4, 2026-10-16 13:51
- **Commit:** the tagged commit

Unusual:

- **Built on 21 R4, not 21 LTS.** On 4D 21.2 (build 21.100579) `BUILD APPLICATION`
  froze in the signing stage: `codesign` blocked in `write()` on a full 64 KB pipe
  that 4D never drained. The same command run by hand finished in 0.02 s, so it
  is a 4D defect, not slow timestamping. 21 R4 signs normally. This component is
  for 21 R4 and later hosts; loading it in a 21.x LTS host is untested.
- **Built from the working tree, committed afterwards.** The tagged commit
  captures that tree as it stood after the build: version strings, the 21-form
  declaration toggles and the regenerated documentation.
- **Documentation pages.** The build's second documentation pass, on R4,
  generated 84 pages not previously in the repository, including `Compiler_*`,
  `Constants_*`, `Test_*`, `aaaMods` and `bbb_DELETE_*`. Committed as generated.
