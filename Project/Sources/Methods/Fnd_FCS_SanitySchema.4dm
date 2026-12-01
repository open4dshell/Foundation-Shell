//%attributes = {"invisible":true,"folder":"Fnd_FCS_Local","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_SanitySchema --> Object

// Reads the forms schema (formsSchema.json) of the 4D application that is running.

// Access: Private

// Parameters: None

// Returns:
//   $found_o : Object : schema (the parsed schema, or Null when the file is missing or does
//      not parse) and path (the file's platform path)

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE()->$found_o : Object

var $schema_file : 4D.File
var $oldHandler_t; $text_t : Text
var $parsed_v : Variant

// Found the way Gen_FormCheck finds it
If (Is macOS)
	$schema_file:=Folder(Application file; fk platform path).folder("Contents").folder("Resources").file("formsSchema.json")
Else
	$schema_file:=File(Application file; fk platform path).parent.folder("Resources").file("formsSchema.json")
End if

$found_o:=New object("schema"; Null; "path"; $schema_file.platformPath)

If ($schema_file.exists)
	$text_t:=$schema_file.getText()

	If ((Length($text_t)>0) && (Character code(Substring($text_t; 1; 1))=65279))
		$text_t:=Substring($text_t; 2)
	End if

	$parsed_v:=Null
	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$parsed_v:=JSON Parse($text_t)
	ON ERR CALL($oldHandler_t)

	If (Value type($parsed_v)=Is object)
		$found_o.schema:=$parsed_v
	End if
End if
