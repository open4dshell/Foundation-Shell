//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookUpdate ($name_t : Text; $hostCode_t : Text) --> Object

// Classifies a host's hook method against the templates Foundation has shipped
//   (Resources/Fnd_Shell_Installer/HookTemplates.json). Reads no host: pass the hook's code.
//   Returns an object:
//     name           : Text   : the hook's name
//     state          : Text   : "current" (the current template), "superseded" (an earlier template,
//                               untouched), "edited" (anything else) or "unknown" (no template of
//                               that name, or no code)
//     offer          : Text   : "none" (nothing to offer), "replace" (write the current template),
//                               "merge" (write the merge: Foundation's changes since the template the
//                               hook started from, applied to the hook), "conflict" (the merge has
//                               conflicts) or "compare" (the template the hook started from is not
//                               known, or is the current one but the hook lacks a line of its code,
//                               so only a comparison is possible)
//     baseRelease    : Text   : the releases of the template the hook started from, "" if unknown
//     currentRelease : Text   : the release the current template belongs to
//     baseText       : Text   : that template (CR line ends), "" if unknown
//     currentText    : Text   : the current template (CR line ends, today's date)
//     merge          : Object : the Fnd_Gen_DiffMerge3 result, for "merge" and "conflict", else Null
//     hostText       : Text   : the code passed in
//     changeNotes    : Collection : what Foundation changed since the template the hook started from:
//                               {release; note} for each shipped version newer than it that has a
//                               note (HookTemplates.json "note"), newest first; empty if the hook is
//                               current or its base is unknown
//   Texts are compared normalised (see
//   Fnd_Gen_HookNormalise). The template the hook started from is the shipped
//   version with the fewest changed lines against the hook, accepted only if at least half of its
//   non-empty lines are in the hook too.

// Access: Private

// Parameters:
//   $name_t     : Text : The hook method's name
//   $hostCode_t : Text : The host's code for it

// Returns:
//   $update_o : Object : The classification

// Created by Wayne Stewart (Claude) on 2026-11-23
// Wayne Stewart (Claude), 2026-12-03 - A host hook is compared as Fnd_Gen_HookNormalise gives it, so its arrow lines do not matter
// Wayne Stewart (Claude), 2026-12-03 - changeNotes: the notes of the versions newer than the one the hook began from
// ----------------------------------------------------

#DECLARE($name_t : Text; $hostCode_t : Text)->$update_o : Object

var $oldHandler_t; $today_t; $normHost_t; $normVersion_t; $baseText_t; $currentText_t; $key_t : Text
var $i; $exact_i; $baseIndex_i; $changed_i; $bestChanged_i; $bestIndex_i; $common_i; $nonEmpty_i; $bestCommon_i; $bestNonEmpty_i; $k : Integer
var $versions_c; $hostKeys_c; $hostLines_c; $versionKeys_c; $hunks_c; $deleted_c; $baseKeys_c; $baseLines_c; $currentKeys_c; $currentLines_c : Collection
var $archive_o; $hunk_o; $keys_o; $merge_o : Object
var $archive_file : 4D.File

$update_o:=New object("name"; $name_t; "state"; "unknown"; "offer"; "none"; "baseRelease"; ""; "currentRelease"; ""; "baseText"; ""; "currentText"; ""; "merge"; Null; "hostText"; $hostCode_t; "changeNotes"; New collection)

$archive_file:=File("/RESOURCES/Fnd_Shell_Installer/HookTemplates.json")

If ($archive_file.exists)
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$archive_o:=JSON Parse($archive_file.getText("UTF-8"))
	ON ERR CALL($oldHandler_t)
End if

If ($archive_o#Null)
	$versions_c:=$archive_o[$name_t]
End if

$hostKeys_c:=Fnd_Gen_HookLines($hostCode_t; True)

If (($versions_c#Null) && ($versions_c.length>0) && ($hostKeys_c.length>0))
	$today_t:=Substring(String(Current date; ISO date); 1; 10)
	$currentText_t:=Replace string($versions_c[0].text; "{{date}}"; $today_t; *)
	$update_o.currentText:=$currentText_t
	$update_o.currentRelease:=String($versions_c[0].releases[0])
	$normHost_t:=Fnd_Gen_HookNormalise($hostCode_t)  // Not the keys joined: Fnd_Gen_HookNormalise also drops the arrow lines

	// Is it exactly a shipped template? Index 0 is the current one.
	$exact_i:=-1
	$baseIndex_i:=-1
	$i:=0

	While (($exact_i<0) && ($i<$versions_c.length))
		$normVersion_t:=Fnd_Gen_HookNormalise($versions_c[$i].text)

		If (Compare strings($normHost_t; $normVersion_t; sk char codes)=0)
			$exact_i:=$i
		End if

		$i:=$i+1
	End while

	Case of
		: ($exact_i=0)
			$update_o.state:="current"

		: ($exact_i>0)
			$update_o.state:="superseded"
			$baseIndex_i:=$exact_i
			$update_o.offer:="replace"
			$update_o.baseRelease:=$versions_c[$exact_i].releases.join(", ")
			$update_o.baseText:=Replace string($versions_c[$exact_i].text; "{{date}}"; $today_t; *)

		Else
			$update_o.state:="edited"
			$update_o.offer:="compare"
			$bestIndex_i:=-1
			$bestChanged_i:=2147483647

			// The version needing the fewest changed lines to become the host's hook; the newest wins a tie
			For ($i; 0; $versions_c.length-1)
				$versionKeys_c:=Fnd_Gen_HookLines($versions_c[$i].text; True)
				$hunks_c:=Fnd_Gen_DiffLines($versionKeys_c; $hostKeys_c)
				$changed_i:=0
				$deleted_c:=New collection

				For each ($hunk_o; $hunks_c)
					$changed_i:=$changed_i+$hunk_o.deletedA+$hunk_o.insertedB

					For ($k; $hunk_o.startA; ($hunk_o.startA+$hunk_o.deletedA)-1)
						$deleted_c.push($k)
					End for
				End for each

				If ($changed_i<$bestChanged_i)
					$bestChanged_i:=$changed_i
					$bestIndex_i:=$i

					// Non-empty lines of that version, and how many of them the host has too
					$nonEmpty_i:=0
					$common_i:=0

					For ($k; 0; $versionKeys_c.length-1)

						If (Length($versionKeys_c[$k])>0)
							$nonEmpty_i:=$nonEmpty_i+1

							If ($deleted_c.indexOf($k)<0)
								$common_i:=$common_i+1
							End if
						End if

					End for

					$bestNonEmpty_i:=$nonEmpty_i
					$bestCommon_i:=$common_i
				End if

			End for

			If (($bestIndex_i>=0) && ($bestNonEmpty_i>0) && (($bestCommon_i*2)>=$bestNonEmpty_i))
				$baseIndex_i:=$bestIndex_i
				$update_o.baseRelease:=$versions_c[$bestIndex_i].releases.join(", ")
				$baseText_t:=Replace string($versions_c[$bestIndex_i].text; "{{date}}"; $today_t; *)
				$update_o.baseText:=$baseText_t

				If ($bestIndex_i=0)
					// Started from the current template: nothing to merge. But a line of Foundation's code the
					//   hook lacks (deleted, or the template changed within a release) must still be reviewed.
					$currentKeys_c:=Fnd_Gen_HookLines($currentText_t; True)
					$update_o.offer:="none"
					
					For each ($key_t; $currentKeys_c)
						
						If (($update_o.offer="none") && (Length($key_t)>0) && (Substring($key_t; 1; 2)#"//") && ($hostKeys_c.indexOf($key_t)<0))
							$update_o.offer:="compare"
						End if
						
					End for each

				Else
					$hostLines_c:=Fnd_Gen_HookLines($hostCode_t)
					$baseLines_c:=Fnd_Gen_HookLines($baseText_t)
					$baseKeys_c:=Fnd_Gen_HookLines($baseText_t; True)
					$currentLines_c:=Fnd_Gen_HookLines($currentText_t)
					$currentKeys_c:=Fnd_Gen_HookLines($currentText_t; True)
					$keys_o:=New object("base"; $baseKeys_c; "ours"; $hostKeys_c; "theirs"; $currentKeys_c)
					$merge_o:=Fnd_Gen_DiffMerge3($baseLines_c; $hostLines_c; $currentLines_c; $keys_o)
					$update_o.merge:=$merge_o

					Case of
						: (Not($merge_o.clean))
							$update_o.offer:="conflict"

						: (Compare strings(Fnd_Gen_HookNormalise($merge_o.text); $normHost_t; sk char codes)=0)
							$update_o.offer:="none"  // The hook already holds every change Foundation made

						Else
							$update_o.offer:="merge"
					End case
				End if

			Else
				$update_o.baseRelease:=""
			End if
	End case

	// The versions newer than the base, newest first (index 0 is the newest); the release a version arrived in is its last
	For ($i; 0; $baseIndex_i-1)

		If (Length(String($versions_c[$i].note))>0)
			$update_o.changeNotes.push(New object("release"; String($versions_c[$i].releases[$versions_c[$i].releases.length-1]); "note"; String($versions_c[$i].note)))
		End if

	End for
End if
