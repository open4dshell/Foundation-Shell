//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_DevConfigForTable ($inTableNumber_i : Integer) --> $config_o : Object

// Returns the cached developer configuration for a table (Fnd.out.devConfig,
//   keyed by table name), loading it from Resources/Foundation/Fnd_Out/<Table>.json
//   through Fnd_Out_DevConfigLoad the first time it's asked for. The result
//   is the cached object itself, not a copy, so a hook such as
//   Fnd_Out_HideField mutates it directly - and it stays mutated for the rest
//   of the process, since nothing here re-reads the file until the next
//   Fnd_Out_DevConfigSave.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table whose developer configuration to fetch

// Returns:
//   $config_o : Object : offer:{hide; only}, formulas, builtInLayouts,
//               appearance, allowCustomColumns, standard (the table's Standard
//               layout override, Null when it has none) - the live cached
//               object, not a copy

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$config_o : Object

var $tableName_t : Text

$tableName_t:=Table name($inTableNumber_i)

If (Fnd.out.devConfig=Null)
	Fnd.out.devConfig:=New object
End if

If (Fnd.out.devConfig[$tableName_t]=Null)
	Fnd.out.devConfig[$tableName_t]:=Fnd_Out_DevConfigLoad($inTableNumber_i)
End if

$config_o:=Fnd.out.devConfig[$tableName_t]
