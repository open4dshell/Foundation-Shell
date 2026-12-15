//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_fieldName (Formula {; table number}) --> Text

// Pass a formula to determine
// the header to include in the display listbox

// Fnd_Out_fieldName("invoice.client.FirstName") --> FirstName

// With a table, a path that ends at a stored field gives its Fnd_VS virtual name.

// Access: Shared

// Parameters: 
//   $theFormula_t : Text : A formula
//   $tableNum_i : Integer : The table the formula starts from (optional)

// Returns: 
//   $fieldName_t : Text : The name of the field

// Created by Wayne Stewart (2022-04-19)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-13 - Optional table: returns the Fnd_VS virtual field name
// Wayne Stewart (Claude), 2026-12-15 - Calls Fnd_Grid_FieldName
// ----------------------------------------------------

#DECLARE($theFormula_t : Text; $tableNum_i : Integer)->$fieldName_t : Text

var $table_i : Integer

If (Count parameters>=2)
	$table_i:=$tableNum_i
End if

$fieldName_t:=Fnd_Grid_FieldName($theFormula_t; $table_i)
