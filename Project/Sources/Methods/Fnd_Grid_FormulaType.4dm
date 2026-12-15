//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_FormulaType ($inFormula_t : Text; $inEntity_o : Object) --> $fieldType_i : Integer

// Works out the column type for a This-based formula by running it once
//   against an entity and looking at what comes back. Is text when there is
//   no entity to try it on, when the formula fails, or when the result is
//   something a column can't show as itself.

// Access: Private

// Parameters:
//   $inFormula_t : Text : A formula written against This
//   $inEntity_o : Object : An entity of the list's table (may be Null)

// Returns:
//   $fieldType_i : Integer : Is text, Is real, Is longint, Is date, Is time,
//               Is boolean or Is picture

// Created by Wayne Stewart (Claude) on 2026-09-20
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_FormulaType
// ----------------------------------------------------

#DECLARE($inFormula_t : Text; $inEntity_o : Object)->$fieldType_i : Integer

var $formula_func : 4D.Function
var $result_v : Variant
var $oldHandler_t : Text
var $valueType_i : Integer

$fieldType_i:=Is text

If ($inEntity_o#Null)

	$oldHandler_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	$formula_func:=Formula from string($inFormula_t)
	$result_v:=$formula_func.call($inEntity_o)
	ON ERR CALL($oldHandler_t)

	$valueType_i:=Value type($result_v)

	If ($valueType_i=Is real) | ($valueType_i=Is longint) | ($valueType_i=Is date) | ($valueType_i=Is time) | ($valueType_i=Is boolean) | ($valueType_i=Is picture)
		$fieldType_i:=$valueType_i
	End if

End if
