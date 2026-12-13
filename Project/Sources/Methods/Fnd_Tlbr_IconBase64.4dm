//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_IconBase64 (path) --> Text

// Reads a picture file and answers its bytes as base64 text on one line, the form
//   Fnd_Tlbr_IconStrip wants. Answers an empty text when the file does not exist.

// Access: Private

// Parameters:
//   $path_t : Text : The platform path of the picture file

// Returns:
//   $base64_t : Text : The base64 text

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($path_t : Text)->$base64_t : Text

var $bytes_x : Blob
var $file_f : 4D.File

$base64_t:=""

If ($path_t#"")
	$file_f:=File($path_t; fk platform path)
	
	If ($file_f.exists)
		$bytes_x:=$file_f.getContent()
		BASE64 ENCODE($bytes_x; $base64_t)
		$base64_t:=Replace string(Replace string($base64_t; Char(13); ""); Char(10); "")
	End if 
End if 
