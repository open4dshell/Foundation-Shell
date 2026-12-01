//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_CustomAllowed () --> $allowed_b : Boolean

// May the user add, edit and delete custom columns (formulas) in this list?
//   True only when all three layers allow it, each of which defaults to True:
//   the application default (Fnd_Out_Default, tag allowCustom), the table's
//   Resources/Foundation/Fnd_Out/<Table>.json allowCustomColumns, and the list's own
//   choice (Fnd_Out_AllowCustomColumns, from Fnd_Hook_IO_DisplayTable) - which counts
//   only when that call was made.

// Access: Private

// Parameters: None

// Returns:
//   $allowed_b : Boolean : True when custom columns may be changed

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE()->$allowed_b : Boolean

var $config_o : Object

$allowed_b:=True

If (Value type(Storage.Fnd.Out.defaults.allowCustom)=Is boolean)
	$allowed_b:=Storage.Fnd.Out.defaults.allowCustom
End if

If ($allowed_b) && (Fnd.out.currentTable#0)
	$config_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)
	If (Value type($config_o.allowCustomColumns)=Is boolean)
		$allowed_b:=$config_o.allowCustomColumns
	End if
End if

If ($allowed_b) && (Bool(Fnd.out.allowCustomSet))
	$allowed_b:=Bool(Fnd.out.allowCustom)
End if
