//%attributes = {"invisible":true,"folder":"Fnd_File","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_File_FilePathToFolderName (Path to a document) --> The containing folder

// From the 4D Documentation. Takes a fully qualified path name and strips
//   off the file name so we’re left with just the path name to the folder.
// from 4DToday tips

// Accepts a platform path or a POSIX path, and answers in the separators it was
// given. The trailing separator is kept. A path with no separator in it comes
// back whole, so a bare file name is returned as though it were a folder path.

// Access: Private

// Parameters:
//   $originalPath : text : Path to a document

// Returns:
//   $folderPath_t : text : Path to the containing folder

// Created by Wayne Stewart (2016-11-16)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($originalPath : Text)->$folderPath_t : Text

var $len_i; $pos_i; $char_i; $dirSymbolAscii_i : Integer
var $scannedPath_t : Text

$dirSymbolAscii_i:=Character code(Folder separator)

// Scanned with "/" folded onto the platform separator, so one pass reads either
//   kind of path; cut from the original, so the answer keeps the separators the
//   caller used. See Fnd_File_FilePathToFileName for the longer note.
$scannedPath_t:=Replace string($originalPath; "/"; Folder separator)

$len_i:=Length($scannedPath_t)
$pos_i:=0

For ($char_i; $len_i; 1; -1)
	If (Character code($scannedPath_t[[$char_i]])=$dirSymbolAscii_i)
		$pos_i:=$char_i
		$char_i:=0
	End if 
End for 

If ($pos_i>0)
	$folderPath_t:=Substring($originalPath; 1; $pos_i)
Else 
	$folderPath_t:=$originalPath
End if 
