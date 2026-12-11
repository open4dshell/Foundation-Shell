//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HostFoldersMatch (folder; folder) --> Boolean

// Tells whether two folders hold the same files, at any depth, with the same contents.
//   Files are compared as Fnd_Gen_HostFileHash compares them, so the line endings and a
//   leading byte-order mark of a text file do not count. .DS_Store files are ignored.

// Access: Private

// Parameters:
//   $first_folder : 4D.Folder : One folder
//   $second_folder : 4D.Folder : The other

// Returns:
//   $match_b : Boolean : True if the folders match

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($first_folder : 4D.Folder; $second_folder : 4D.Folder)->$match_b : Boolean

var $i : Integer
var $relative_t; $prefix_t : Text
var $first_o; $second_o; $files_o; $entry_o : Object
var $pending_c : Collection
var $file_file : 4D.File
var $folder_folder : 4D.Folder

// Keyed by the path inside each folder, built from names: a file's own path may differ in
//   form from its folder's (/var and /private/var on macOS), and a key matches exactly,
//   where text comparison honours @
$first_o:=New object
$second_o:=New object
For ($i; 1; 2)
	$files_o:=Choose($i=1; $first_o; $second_o)
	$pending_c:=New collection(New object("folder"; Choose($i=1; $first_folder; $second_folder); "prefix"; ""))
	While ($pending_c.length>0)
		$entry_o:=$pending_c.shift()
		$prefix_t:=$entry_o.prefix
		For each ($file_file; $entry_o.folder.files())
			If ($file_file.fullName#".DS_Store")
				$files_o[$prefix_t+$file_file.fullName]:=$file_file
			End if 
		End for each 
		For each ($folder_folder; $entry_o.folder.folders())
			$pending_c.push(New object("folder"; $folder_folder; "prefix"; $prefix_t+$folder_folder.fullName+"/"))
		End for each 
	End while 
End for 

$match_b:=(OB Keys($first_o).length=OB Keys($second_o).length)
For each ($relative_t; $first_o)
	If ($match_b)
		$match_b:=($second_o[$relative_t]#Null)
		If ($match_b)
			$match_b:=(Fnd_Gen_HostFileHash($first_o[$relative_t])=Fnd_Gen_HostFileHash($second_o[$relative_t]))
		End if 
	End if 
End for each 
