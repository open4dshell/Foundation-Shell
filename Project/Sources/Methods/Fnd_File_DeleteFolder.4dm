//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_File","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_File_DeleteFolder (Path)

// Deletes a folder and all contained files and folders

// A path that is not a folder is a no-op. The path may be given with or without
// its trailing separator.

// Access: Shared

// Parameters:
//   $PathName_t : TEXT : The Path to the folder

// Created by Wayne Stewart (2016-11-15)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($PathName_t : Text)

var $target_folder : 4D.Folder

// Guarded, because Folder("") raises where Test path name("") only reported
//   that it found nothing, and this method has always been a no-op on a path
//   that is not a folder.
If (Length($PathName_t)>0)
	$target_folder:=Folder($PathName_t; fk platform path)
End if 

If (($target_folder#Null) && ($target_folder.exists))
	
	// The walk this replaces listed the documents recursively and deleted them,
	//   then handed each subfolder to Fnd_File_DeleteEmptyFolder — concatenating
	//   the child name with no separator between, so it only ever worked on a
	//   path that already ended in one. The final call on the folder itself did
	//   the whole job anyway, which is why the defect never showed.
	$target_folder.delete(fk recursive)
	
End if 
