//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_fieldType (Formula or field pointer {; table number}) --> Long

// Pass either the field pointer or a formula to determine
// the field type to include in the display listbox
// Fnd_Out_fieldType(->[Client]ID) --> 9 (Is longint)
// Fnd_Out_fieldType("invoice.client.FirstName") --> 0 (Is alpha field)
// A "Formula: " path gives Is text, or Is picture when the formula returns one
// A formula is read from the table given, or from the output list's table when none is.

// Access: Shared

// Parameters:
//   $theFormula_t : Variant : A field pointer or a valid formula
//   $tableNum_i : Integer : The table the formula starts from (optional)

// Returns:
//   $fieldType_i : Long : Field Type (-1 indicates error)

// Created by Wayne Stewart (2022-04-20)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-15 - Calls Fnd_Grid_FieldType
// ----------------------------------------------------

#DECLARE($theFormula_t : Variant; $tableNum_i : Integer)->$fieldType_i : Integer

var $table_i : Integer
var $needsTable_b : Boolean

$table_i:=$tableNum_i

If (Count parameters<2)  // A table given means the caller is not the output list, which may never have run
	Fnd_Out_Init
	// Only a formula that reads the datastore needs a table: not a field pointer, and not a method()-shaped path
	$needsTable_b:=(Value type($theFormula_t)=Is text) && (($theFormula_t="Formula:@") | (Position("("; $theFormula_t)=0))
	If ($needsTable_b)
		If (Fnd.out.currentTable=0)
			Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
		End if
		$table_i:=Fnd.out.currentTable
	End if
End if

$fieldType_i:=Fnd_Grid_FieldType($theFormula_t; $table_i)
