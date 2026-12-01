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
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer; $inState_o : Object)

var $file_file : 4D.File

$file_file:=Fnd_Out_PrefFile($inTableNumber_i)
$file_file.parent.create()
$file_file.setText(JSON Stringify($inState_o; *); "UTF-8")
