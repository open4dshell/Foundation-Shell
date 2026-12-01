//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PrefRead ($inTableNumber_i : Integer) --> $state_o : Object

// Reads a table's list definition from its own file (Fnd_Out_PrefFile).
//   Until that file exists, the definition is taken from where it used to
//   live - the "Fnd_Out_<Table>Default" object in the Fnd_Pref document - so
//   nothing a user already set up is lost; the first Fnd_Out_PrefWrite then
//   moves it. Never returns Null: with nothing saved, or a file that won't
//   parse, the result is an empty object.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table

// Returns:
//   $state_o : Object : The saved definition, or an empty object

// Created by Wayne Stewart (Claude) on 2026-09-20
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$state_o : Object

var $file_file : 4D.File
var $oldHandler_t : Text

$file_file:=Fnd_Out_PrefFile($inTableNumber_i)

If ($file_file.exists)

	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$state_o:=JSON Parse($file_file.getText("UTF-8"))
	ON ERR CALL($oldHandler_t)

Else

	$state_o:=Fnd_Pref_GetObject(Fnd_Out_ViewOptionsPrefName($inTableNumber_i); Null; Fnd_Pref_Local)

End if

If ($state_o=Null)
	$state_o:=New object
End if
