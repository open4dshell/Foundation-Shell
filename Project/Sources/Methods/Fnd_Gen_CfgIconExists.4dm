//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconExists (name {; target}) --> Boolean

// Answers whether any of the twelve toolbar files of an icon name (Round_<name>, <name> and 16_<name>,
//   each with "", "@2x", "_dark" and "@2x_dark") is already in the folder the converter writes to.

// Access: Private

// Parameters:
//   $name_t : Text : The icon's name
//   $target_d : 4D.Folder : The folder to look in (optional, default the host's Resources/Foundation/Toolbar)

// Returns:
//   $exists_b : Boolean : True when at least one of the files is there

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($name_t : Text; $target_d : 4D.Folder)->$exists_b : Boolean

var $prefix_t; $suffix_t : Text
var $folder_d : 4D.Folder

$exists_b:=False

If ($target_d#Null)
	$folder_d:=$target_d
Else 
	$folder_d:=Folder("/RESOURCES/Foundation/Toolbar"; *)
End if 

If (($name_t#"") && ($folder_d.exists))
	For each ($prefix_t; New collection("Round_"; ""; "16_"))
		For each ($suffix_t; New collection(""; "@2x"; "_dark"; "@2x_dark"))
			If ($folder_d.file($prefix_t+$name_t+$suffix_t+".png").exists)
				$exists_b:=True
			End if 
		End for each 
	End for each 
End if 
