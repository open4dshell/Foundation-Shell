//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookStage ($states_c : Collection {; $parent_folder : 4D.Folder}) --> 4D.Folder

// Writes each hook's versions to disk, so the developer can open them in any tool while
//   reviewing: a new folder "Hook review <yyyy-mm-dd hh-mm-ss>" holding, for each hook,
//   <name>.yours.4dm (the host's code), <name>.foundation.4dm (Foundation's current version),
//   <name>.original.4dm (the version the host's hook began from, when known) and
//   <name>.merged.4dm (the merge, for a merge or conflict). The files are UTF-8 with LF line
//   ends. Each state in $states_c gains a files property {yours; foundation; original; merged}
//   of platform paths, "" where there is no file. The new folder goes in the host database's
//   Foundation Backups folder unless $parent_folder is passed. Returns the new folder; it is
//   kept as a record and never deleted.

// Access: Private

// Parameters:
//   $states_c      : Collection : Results of Fnd_Gen_HookUpdate
//   $parent_folder : 4D.Folder  : Where to make the new folder (optional, default the host's Foundation Backups)

// Returns:
//   $stage_folder : 4D.Folder : The folder written

// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window
// ----------------------------------------------------

#DECLARE($states_c : Collection; $parent_folder : 4D.Folder)->$stage_folder : 4D.Folder

var $oldHandler_t; $stamp_t : Text
var $parts_c : Collection
var $state_o; $files_o; $part_o : Object
var $part_file : 4D.File

If ($parent_folder=Null)
	$parent_folder:=Folder(Get 4D folder(Database folder; *); fk platform path).folder("Foundation Backups")
End if

$stamp_t:=Replace string(Replace string(String(Current date; ISO date; Current time); "T"; " "); ":"; "-")
$stage_folder:=$parent_folder.folder("Hook review "+$stamp_t)

$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
$stage_folder.create()
ON ERR CALL($oldHandler_t)

For each ($state_o; $states_c)
	$files_o:=New object("yours"; ""; "foundation"; ""; "original"; ""; "merged"; "")

	$parts_c:=New collection
	$parts_c.push(New object("key"; "yours"; "text"; String($state_o.hostText)))
	$parts_c.push(New object("key"; "foundation"; "text"; String($state_o.currentText)))

	If (Length(String($state_o.baseText))>0)
		$parts_c.push(New object("key"; "original"; "text"; String($state_o.baseText)))
	End if

	If ($state_o.merge#Null)
		$parts_c.push(New object("key"; "merged"; "text"; String($state_o.merge.text)))
	End if

	For each ($part_o; $parts_c)
		$part_file:=$stage_folder.file($state_o.name+"."+$part_o.key+".4dm")

		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$part_file.setText($part_o.text; "UTF-8"; Document with LF)
		ON ERR CALL($oldHandler_t)

		If ($part_file.exists)
			$files_o[$part_o.key]:=$part_file.platformPath
		End if
	End for each

	$state_o.files:=$files_o
End for each
