//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_AddItem (position; label; method{; ->field{; type}})

// Called by the protected "Fnd_Sort_Add" routines to add stuff to the collections on Fnd.Sort.
// If the label is blank, the field name will be used.

// Access: Private

// Parameters: 
//   $inPosition_i : Position : The position
//   $inFieldName_t : Text : The label
//   $method_t : Text : The method
//   $inField_ptr : Pointer : The field (optional)
//   $inFieldType_i : Longint : The field's type (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 20, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPosition_i : Integer; $inFieldName_t : Text; $method_t : Text; $inField_ptr : Pointer; $inFieldType_i : Integer)

var $position_i; $fieldType_i; $fieldLength_i : Integer
var $fieldName_t : Text
var $fieldIndexed_b : Boolean

$position_i:=$inPosition_i
$fieldName_t:=$inFieldName_t
$fieldType_i:=0

Fnd_Sort_Init

If (Count parameters>=4)
	Fnd.Sort.Field_ptr:=$inField_ptr  // Otherwise Field_ptr stays as it was, which is okay.
	If ($fieldName_t="")
		$fieldName_t:=Fnd_VS_FieldName(Fnd.Sort.Field_ptr)
		//If (Fnd_Gen_ComponentAvailable("Fnd_VS"))
		//EXECUTE METHOD("Fnd_VS_FieldName"; $fieldName_t; Fnd_Sort_Field_ptr)
		//Else 
		//$fieldName_t:=Field name(Fnd_Sort_Field_ptr)
		//End if 
	End if 
	
	If (Count parameters>=5)
		$fieldType_i:=$inFieldType_i
	Else 
		GET FIELD PROPERTIES(Fnd.Sort.Field_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b)
	End if 
End if 

Case of 
	: ($position_i<1)
		$position_i:=1
	: ($position_i>(Fnd.Sort.Fields_c.length+1))
		$position_i:=Fnd.Sort.Fields_c.length+1
End case 

// The collections are 0-based, the position is 1-based.
Fnd.Sort.FieldNames_c.insert($position_i-1; $fieldName_t)
Fnd.Sort.Fields_c.insert($position_i-1; Fnd.Sort.Field_ptr)
Fnd.Sort.FieldTypes_c.insert($position_i-1; $fieldType_i)
Fnd.Sort.MethodNames_c.insert($position_i-1; $method_t)
