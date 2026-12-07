//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","lang":"en","folder":"Fnd_Gen"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_FieldIsVisible ( fieldPtr | tableNum {; fieldNum}  --> ReturnType

// Determines if a field is visible

// Access: Shared

// Parameters: 
// Variant One :  :
//   $inField_ptr : Pointer : Field pointer
// Variant Two :  : 
//   $inField_ptr : Longint : Table number
//   $inFieldNumber_i : Longint : Field number

// Returns: 
//   $isFieldVisible_b : Boolean : True - the field is visible

// Created by Wayne Stewart (2023-05-01)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inField_ptr : Variant; $inFieldNumber_i : Integer)->$isFieldVisible_b : Boolean

var $tableNumber_i; $fieldNumber_i; $fieldType_i; $fieldLength_i; $ValueType_i : Integer
var $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b : Boolean
var $field_ptr : Pointer

$ValueType_i:=Value type($inField_ptr)

Case of 
	: ($ValueType_i=Is pointer)
		$field_ptr:=$inField_ptr
		
	: ($ValueType_i=Is longint)\
		 | ($ValueType_i=Is integer)\
		 | ($ValueType_i=Is real)
		$tableNumber_i:=$inField_ptr
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "An unexpected variable type was passed to this method: "+String($ValueType_i))
End case 

If (Count parameters=2)
	$field_ptr:=Field($tableNumber_i; $inFieldNumber_i)
End if 

GET FIELD PROPERTIES($field_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b)

$isFieldVisible_b:=Not($fieldInvisible_b)