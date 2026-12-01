//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_AllowCustomColumns ({$allow_b : Boolean}) --> $allowed_b : Boolean

// Developer configuration: may the user add, edit and delete custom columns
//   (formulas) in the current list? Call with a value from
//   Fnd_Hook_IO_DisplayTable to set it for this list; call with nothing to read
//   what applies, which is the application default (Fnd_Out_Default with
//   Fnd_Out_AllowCustomColumns), the table's allowCustomColumns and this list's
//   value, all of which must allow it. Formulas already added stay listed,
//   under Custom Columns, whatever the answer.

// Access: Shared

// Parameters:
//   $allow_b : Boolean : False to forbid custom columns in this list (optional)

// Returns:
//   $allowed_b : Boolean : Whether custom columns are allowed in this list

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($allow_b : Boolean)->$allowed_b : Boolean

var $numberOfParameters_i : Integer

Fnd_Out_Init

$numberOfParameters_i:=Count parameters

If ($numberOfParameters_i>=1)
	Fnd.out.allowCustom:=$allow_b
	Fnd.out.allowCustomSet:=True
End if

$allowed_b:=Fnd_Out_CustomAllowed()
