//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HostFileHash ($file_file : 4D.File) --> Text

// The SHA-256 of a file as lowercase hex, computed so that it equals the hash
//   Release/Scripts/build-hostforms.sh writes to HostFormHashes.json. A file ending .4DForm,
//   .4dm or .json is text: every carriage return is removed and a leading byte order mark is
//   dropped before hashing, so line endings and a BOM do not change the result. Any other file
//   is hashed as its raw bytes. Returns an empty text if the file does not exist.

// Access: Private

// Parameters:
//   $file_file : 4D.File : The file to hash

// Returns:
//   $hash_t : Text : 64 lowercase hex characters, or "" if the file is not there

// Created by Wayne Stewart (Claude) on 2026-11-18
// ----------------------------------------------------

#DECLARE($file_file : 4D.File)->$hash_t : Text

var $content_x : Blob
var $text_t : Text

If (($file_file#Null) && $file_file.exists)
	$content_x:=$file_file.getContent()

	If (New collection(".4dform"; ".4dm"; ".json").indexOf(Lowercase($file_file.extension))>=0)
		// Decoded here rather than by getText, whose end-of-line and BOM handling follows the document
		$text_t:=Convert to text($content_x; "utf-8")
		$text_t:=Replace string($text_t; Char(Carriage return); "")

		If ((Length($text_t)>0) && (Character code(Substring($text_t; 1; 1))=65279))
			$text_t:=Substring($text_t; 2)
		End if

		$hash_t:=Lowercase(Generate digest($text_t; SHA256 digest))

	Else
		$hash_t:=Lowercase(Generate digest($content_x; SHA256 digest))
	End if
End if
