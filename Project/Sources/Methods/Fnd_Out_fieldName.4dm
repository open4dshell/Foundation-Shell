//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_fieldName (Formula) --> Text

// Pass a formula to determine
// the header to include in the display listbox

// Fnd_Out_fieldTitle("invoice.client.FirstName") --> FirstName

// Access: Shared

// Parameters: 
//   $theFormula_t : Text : A formula

// Returns: 
//   $fieldName_t : Text : The name of the field

// Created by Wayne Stewart (2022-04-19)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($theFormula_t : Text)->$fieldName_t : Text

var $relationChain_c : Collection
var $numberOfItems_i : Integer

// Break down the formula
$relationChain_c:=Split string($theFormula_t; "."; sk ignore empty strings)

$numberOfItems_i:=$relationChain_c.length

Case of 
	: ($numberOfItems_i=0)  // They must have passed an empty string
		Fnd_Gen_BugAlert("Fnd_Out_fieldName"; "A listbox formula was not passed.")
		
	: ($numberOfItems_i=1)  // They passed a field from this table
		$fieldName_t:=$theFormula_t
		
	: ($numberOfItems_i>1)  // There is a chain of at least one relation specified
		$fieldName_t:=$relationChain_c[$numberOfItems_i-1]
		
End case 

