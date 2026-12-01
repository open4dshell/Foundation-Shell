//%attributes = {"invisible":true,"folder":"Fnd_File","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_File_FilePathToFileName (Path to document) --> File Name

// Takes a fully qualified path name and returns just the file name.

// Accepts a platform path or a POSIX path. A path with no separator in it comes
// back whole, and a path ending at a separator gives an empty name.

// Access: Private

// Parameters:
//   $originalPath : Text : Path to a document

// Returns:
//   $fileName_t : Text : The document name

// Created by Wayne Stewart (2016-11-16)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($originalPath : Text)->$fileName_t : Text

var $len_i; $pos_i; $char_i; $dirSymbolAscii_i : Integer
var $scannedPath_t : Text

$dirSymbolAscii_i:=Character code(Folder separator)

// Folder separator is the platform separator — ":" on macOS, "\" on Windows —
//   and never "/", so a POSIX path had no separator in it as far as the scan
//   below was concerned and the whole path came back as the name. Neither
//   platform separator can appear inside a name, so folding "/" onto it lets
//   one scan serve both. One character replaces one character, so the position
//   found is still the position in the original.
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
	$fileName_t:=Substring($originalPath; $pos_i+1)
Else 
	$fileName_t:=$originalPath
End if 
