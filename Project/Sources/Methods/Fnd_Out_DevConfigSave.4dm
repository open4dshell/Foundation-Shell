//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_DevConfigSave ($inTableNumber_i : Integer; $inConfig_o : Object {; $inFolder_folder : 4D.Folder})

// Writes a table's developer configuration to Resources/Foundation/Fnd_Out/<Table>.json
//   (in the host's own Resources when run as a component), as pretty-printed
//   JSON, creating the Fnd_Out folder first if it doesn't exist yet. The standard
//   property is written only when it is not Null.

// The optional folder parameter lets Test_Fnd_Out point this at a scratch
//   folder instead of the real host Resources/Foundation/Fnd_Out.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table whose configuration to write
//   $inConfig_o : Object : offer:{hide; only}, formulas, builtInLayouts, standard
//   $inFolder_folder : 4D.Folder : Folder to write to instead of the host's
//               Resources/Foundation/Fnd_Out (optional, for tests)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer; $inConfig_o : Object; $inFolder_folder : 4D.Folder)

var $folder_folder : 4D.Folder
var $file_file : 4D.File
var $write_o : Object
var $tableName_t : Text

If (Count parameters>=3)
	$folder_folder:=$inFolder_folder
Else
	$folder_folder:=Folder("/RESOURCES/"; *).folder("Foundation/Fnd_Out")
End if

If (Not($folder_folder.exists))
	$folder_folder.create()
End if

$tableName_t:=Table name($inTableNumber_i)
$file_file:=$folder_folder.file($tableName_t+".json")

$write_o:=OB Copy($inConfig_o)
If ($write_o.standard=Null)
	OB REMOVE($write_o; "standard")
End if

$file_file.setText(JSON Stringify($write_o; *))
