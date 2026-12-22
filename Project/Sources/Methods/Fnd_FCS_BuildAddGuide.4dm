//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_BuildAddGuide ($remove_b : Boolean)

// Puts the Guide and Toolkit folders at the root of the database inside Documentation/
//   so BUILD APPLICATION carries them in the component, where an agent in a host can
//   read the Guide that matches its build. Call it with False before the build and True
//   after, whether or not the build succeeded. A folder that does not exist is skipped.

// Access: Private

// Parameters:
//   $remove_b : Boolean : False copies Guide and Toolkit into Documentation, True deletes those copies

// Created by Wayne Stewart on 2026-12-21
// ----------------------------------------------------

#DECLARE($remove_b : Boolean)

var $root_folder; $documentation_folder; $source_folder; $copy_folder : 4D.Folder
var $name_t : Text

$root_folder:=Folder(Get 4D folder(Database folder); fk platform path)
$documentation_folder:=$root_folder.folder("Documentation")

For each ($name_t; New collection("Guide"; "Toolkit"))
	$source_folder:=$root_folder.folder($name_t)
	$copy_folder:=$documentation_folder.folder($name_t)
	
	If ($remove_b)
		If ($copy_folder.exists)
			$copy_folder.delete(Delete with contents)
		End if 
		
	Else 
		If ($source_folder.exists)
			If ($copy_folder.exists)
				$copy_folder.delete(Delete with contents)  // A copy left by a build that died
			End if 
			$source_folder.copyTo($documentation_folder; fk overwrite)
		End if 
	End if 
End for each 
