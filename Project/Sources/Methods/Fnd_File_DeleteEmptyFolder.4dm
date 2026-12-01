//%attributes = {"invisible":true,"folder":"Fnd_File","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_File_DeleteEmptyFolder (Path)

// Deletes folder & subfolders (must be empty of files)

// A folder still holding a document cannot go, and raises an error rather than
// removing it. That is the difference from Fnd_File_DeleteFolder, which takes
// the documents with it. The path may be given with or without its trailing
// separator.

// Access: Private

// Parameters:
//   $PathName_t : TEXT : Path to the folder

// Created by Wayne Stewart (2016-11-15)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($PathName_t : Text)

var $target_folder; $child_folder : 4D.Folder

// Guarded, because Folder("") raises where Test path name("") only reported
//   that it found nothing, and this method has always been a no-op on a path
//   that is not a folder.
If (Length($PathName_t)>0)
	$target_folder:=Folder($PathName_t; fk platform path)
End if 

If (($target_folder#Null) && ($target_folder.exists))
	
	// folders() hands back the children as objects, so there is no separator to
	//   get right. Appending one unconditionally is what broke this: given a
	//   path that already ended in the separator it looked for "root::child",
	//   found nothing, and left every subfolder in place.
	For each ($child_folder; $target_folder.folders())
		Fnd_File_DeleteEmptyFolder($child_folder.platformPath)
	End for each 
	
	// Not recursive, so a folder still holding a document raises an error and
	//   stays, which is the whole point of the method.
	$target_folder.delete()
	
End if 
