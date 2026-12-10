//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_DevConfigLoad ($inTableNumber_i : Integer {; $inFolder_folder : 4D.Folder}) --> $config_o : Object

// Reads a table's developer configuration file (Resources/Foundation/Fnd_Out/<Table>.json,
//   in the host's own Resources when run as a component; a file not there is
//   read from Resources/Fnd_Out/<Table>.json, where earlier betas saved it) and returns it with
//   every property defaulted: offer.hide, offer.only, formulas, builtInLayouts,
//   appearance (any of fontName, textSize, rowHeight, rowPixels, vAlign, spareWidth, fill, altFill),
//   allowCustomColumns (Boolean, True), standard (the table's own Standard layout,
//   shaped like a built-in layout without default; Null when the file has none).
//   A missing file, or one that fails to parse, comes back as the all-defaults
//   object rather than raising.

// The optional folder parameter lets Test_Fnd_Out point this at a scratch
//   folder instead of the real host Resources/Foundation/Fnd_Out - it is never supplied
//   in production code, which always reads Folder("/RESOURCES/"; *).

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table whose configuration to read
//   $inFolder_folder : 4D.Folder : Folder to read from instead of the host's
//               Resources/Foundation/Fnd_Out (optional, for tests)

// Returns:
//   $config_o : Object : offer:{hide; only}, formulas, builtInLayouts, appearance,
//               allowCustomColumns, standard (Null when absent)

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer; $inFolder_folder : 4D.Folder)->$config_o : Object

var $folder_folder : 4D.Folder
var $file_file; $oldFile_file : 4D.File
var $useOldFolder_b : Boolean
var $currentOnErrMethod_t; $tableName_t : Text

$tableName_t:=Table name($inTableNumber_i)

If (Count parameters>=2)
	$folder_folder:=$inFolder_folder
Else
	$folder_folder:=Folder("/RESOURCES/"; *).folder("Foundation/Fnd_Out")
	$oldFile_file:=Folder("/RESOURCES/"; *).folder("Fnd_Out").file($tableName_t+".json")  // Earlier betas saved here; read it until the table is next saved
	$useOldFolder_b:=(Not($folder_folder.file($tableName_t+".json").exists) && $oldFile_file.exists)
End if

$config_o:=New object
$config_o.offer:=New object("hide"; New collection; "only"; New collection)
$config_o.formulas:=New collection
$config_o.builtInLayouts:=New collection
$config_o.appearance:=New object
$config_o.allowCustomColumns:=True
$config_o.standard:=Null

If ($useOldFolder_b || $folder_folder.exists)

	If ($useOldFolder_b)
		$file_file:=$oldFile_file
	Else
		$file_file:=$folder_folder.file($tableName_t+".json")
	End if

	If ($file_file.exists)

		$currentOnErrMethod_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		$config_o:=JSON Parse($file_file.getText("UTF-8"))
		ON ERR CALL($currentOnErrMethod_t)

		If ($config_o=Null)
			$config_o:=New object
		End if

		If ($config_o.offer=Null)
			$config_o.offer:=New object("hide"; New collection; "only"; New collection)
		Else
			If ($config_o.offer.hide=Null)
				$config_o.offer.hide:=New collection
			End if
			If ($config_o.offer.only=Null)
				$config_o.offer.only:=New collection
			End if
		End if

		If ($config_o.formulas=Null)
			$config_o.formulas:=New collection
		End if

		If ($config_o.builtInLayouts=Null)
			$config_o.builtInLayouts:=New collection
		End if

		If ($config_o.appearance=Null)
			$config_o.appearance:=New object
		End if

		If (Value type($config_o.standard)#Is object)
			$config_o.standard:=Null
		End if

		If (Value type($config_o.allowCustomColumns)#Is boolean)
			$config_o.allowCustomColumns:=True
		End if

	End if

End if
