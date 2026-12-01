//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_DeleteSyntaxFile

// Deletes Resources/en.lproj/syntaxEN.json.

// 4D writes it during a full compilation and reads it when the project opens.
//   A file written by one 4D version misdescribes the parameters to another —
//   one written by 20 makes 21 R reject nearly every call. It is only useful in
//   a built component, and the build compiles, so it is recreated there.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart on 2026-08-08
// ----------------------------------------------------

var $syntaxFile_t : Text

$syntaxFile_t:=Get 4D folder(Current resources folder)+"en.lproj"+Folder separator+"syntaxEN.json"

If (Test path name($syntaxFile_t)=Is a document)
	DELETE DOCUMENT($syntaxFile_t)
End if 
