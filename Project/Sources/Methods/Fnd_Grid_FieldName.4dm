//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_FieldName (Formula; table number) --> Text

// Pass a formula to determine
// the header to include in the display listbox

// Fnd_Grid_FieldName("invoice.client.FirstName") --> FirstName

// A path that ends at a stored field of the table gives its Fnd_VS virtual name. With
//   table number 0 the name is taken from the path alone.

// Access: Private

// Parameters: 
//   $theFormula_t : Text : A formula
//   $tableNum_i : Integer : The table the formula starts from, or 0

// Returns: 
//   $fieldName_t : Text : The name of the field

// Created by Wayne Stewart (2022-04-19)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-13 - Optional table: returns the Fnd_VS virtual field name
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_fieldName
// ----------------------------------------------------

#DECLARE($theFormula_t : Text; $tableNum_i : Integer)->$fieldName_t : Text

var $relationChain_c : Collection
var $numberOfItems_i : Integer
var $field_ptr : Pointer

// Break down the formula
$relationChain_c:=Split string($theFormula_t; "."; sk ignore empty strings)

$numberOfItems_i:=$relationChain_c.length

Case of 
	: ($numberOfItems_i=0)  // They must have passed an empty string
		Fnd_Gen_BugAlert("Fnd_Grid_FieldName"; "A listbox formula was not passed.")
		
	: ($numberOfItems_i=1)  // They passed a field from this table
		$fieldName_t:=$theFormula_t
		
	: ($numberOfItems_i>1)  // There is a chain of at least one relation specified
		$fieldName_t:=$relationChain_c[$numberOfItems_i-1]
		
End case 

// With a table, a path that ends at a stored field gives its virtual structure name
If (Is table number valid($tableNum_i) && ($theFormula_t#"Formula:@"))
	$field_ptr:=Fnd_Grid_FieldPointer(ds[Table name($tableNum_i)]; $theFormula_t)
	If (Not(Is nil pointer($field_ptr)))
		$fieldName_t:=Fnd_VS_FieldName($field_ptr)
	End if 
End if 
