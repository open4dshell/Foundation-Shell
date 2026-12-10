//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PrefWrite ($inTableNumber_i : Integer; $inState_o : Object)

// Writes a table's list definition to its own file (Fnd_Out_PrefFile),
//   creating the "Fnd_Out" folder on first use. Callers other than the list
//   window itself should go through Fnd_Out_ViewOptionsSave, which fills in
//   the defaults first.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table
//   $inState_o : Object : The definition to save

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-20
// Wayne Stewart, 2026-12-10 - records the Standard columns the state was saved with
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer; $inState_o : Object)

var $file_file : 4D.File
var $state_o; $saved_o : Object

$file_file:=Fnd_Out_PrefFile($inTableNumber_i)
$state_o:=OB Copy($inState_o)

// The Standard columns the saved order and widths were made with. Fnd_Out_OpenDialog
//   drops them when the developer's Standard has changed since. Fnd.out describes the
//   list open in this process; for another table keep whatever the file already says.
If ((Value type(Fnd.out.standardFields)=Is collection) && ($inTableNumber_i=Num(Fnd.out.currentTable)))
	$state_o.standardFields:=Fnd.out.standardFields.join("|")
Else 
	If ($file_file.exists)
		$saved_o:=Fnd_Out_PrefRead($inTableNumber_i)
		If ($saved_o.standardFields#Null)
			$state_o.standardFields:=$saved_o.standardFields
		End if 
	End if 
End if 

$file_file.parent.create()
$file_file.setText(JSON Stringify($state_o; *); "UTF-8")
