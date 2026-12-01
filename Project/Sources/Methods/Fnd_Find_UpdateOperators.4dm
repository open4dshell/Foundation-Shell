//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Find_UpdateOperators ({field index{; form object}})


// Builds Fnd.Find.OperatorStrs_c and OperatorCodes_c for the type of a field.
// When the Find dialog's Form object is passed, its Operators pop-up object and the search value
//   entry area are brought into line as well.


// Access: Private


// Parameters:
//   $inFieldIndex_i : Longint : The 0-based position of the field in Fnd.Find.FieldNames_c (optional, default 0)
//   $form_o : Object : The Find dialog's Form object (optional)


// Returns: Nothing


// Created by Dave Batton on Jul 14, 2003

// Modified by: Walt W Nelson (12/28/15) - added check for 64-bit integer type
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release


// ----------------------------------------------------


#DECLARE($inFieldIndex_i : Integer; $form_o : Object)

var $fieldType_i; $element_i; $fieldIndex_i : Integer
var $oldOperator_t : Text
var $strs_c; $codes_c : Collection
var $withForm_b : Boolean

$withForm_b:=((Count parameters>=2) && ($form_o#Null))

$oldOperator_t:=""  // The operator now showing, so we can try to preserve it.
If ($withForm_b && ($form_o.Operators#Null))
	$oldOperator_t:=String($form_o.Operators.currentValue)
End if 

$fieldIndex_i:=0
If (Count parameters>=1)
	$fieldIndex_i:=$inFieldIndex_i
End if 

$fieldType_i:=Num(Fnd.Find.FieldTypes_c[$fieldIndex_i])

Case of
	: ($fieldType_i=Pointer array)  // It's a multi-field search.

		$strs_c:=New collection
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpContains"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpIs"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpStartsWith"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpEndsWith"))

		$codes_c:=New collection("C"; "="; "SW"; "EW")



	: (($fieldType_i=Is alpha field) | ($fieldType_i=Is text))
		$strs_c:=New collection
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpContains"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpDoesntContain"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpIs"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpIsNot"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpStartsWith"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpEndsWith"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpIsBefore"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "StringOpIsAfter"))

		$codes_c:=New collection("C"; "DC"; "="; "#"; "SW"; "EW"; "<"; ">")



	: (($fieldType_i=Is integer) | ($fieldType_i=Is longint) | ($fieldType_i=Is real) | ($fieldType_i=Is integer 64 bits))  // December 28, 2015: added 64-bit integer
		$strs_c:=New collection
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "NumOpEquals"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "NumOpNotEqual"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "NumOpIsLessThan"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "NumOpIsMoreThan"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "NumOpIsLessThanOrEquals"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "NumOpIsMoreThanOrEquals"))

		$codes_c:=New collection("N="; "N#"; "N<"; "N>"; "N<="; "N>=")



	: (($fieldType_i=Is date) | ($fieldType_i=Is time))
		$strs_c:=New collection
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "DateOpIs"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "DateOpIsBefore"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "DateOpIsAfter"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "DateOpIsNot"))

		$codes_c:=New collection("="; "<"; ">"; "#")



	: ($fieldType_i=Is boolean)
		$strs_c:=New collection
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "BooleanOpIsTrue"))
		$strs_c.push(Fnd_Gen_GetString("Fnd_Find"; "BooleanOpIsFalse"))

		$codes_c:=New collection("T"; "F")



	: ($fieldType_i=Is subtable)
		Fnd_Gen_BugAlert("Fnd_Find_UpdateOperators"; "The Fnd_Find_AddSubfield routine must be used to add subfields to the Find dialog"+".")


	Else 
		Fnd_Gen_BugAlert("Fnd_Find_UpdateOperators"; "Unknown field type: "+String($fieldType_i))
End case 

If ($strs_c#Null)  // Otherwise the previous operators stay, as they always did.
	Fnd.Find.OperatorStrs_c:=$strs_c
	Fnd.Find.OperatorCodes_c:=$codes_c
End if 

If ($withForm_b)
	If (($strs_c#Null) && ($form_o.Operators#Null))
		$form_o.Operators.values:=Fnd.Find.OperatorStrs_c
		$element_i:=Fnd.Find.OperatorStrs_c.indexOf($oldOperator_t)
		If ($element_i<0)
			$element_i:=0  // Default to the first operator: "contains", "equals", "is" or "True".
		End if 
		$form_o.Operators.index:=$element_i
		$form_o.Operators.currentValue:=Fnd.Find.OperatorStrs_c[$element_i]
	End if 

	If ($fieldType_i=Is boolean)  // It's a Boolean.

		$form_o.SearchString_t:=""
		OBJECT SET VISIBLE(*; "Fnd_Find_SearchString_t"; False)  // No need to enter value for Boolean.

	Else 
		OBJECT SET VISIBLE(*; "Fnd_Find_SearchString_t"; True)
	End if 
End if 
