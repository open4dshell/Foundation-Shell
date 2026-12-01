//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_AddItem (position; label; method{; ->field{; type}})

// Called by the protected "Fnd_Find_Add" routines to add stuff to the collections on Fnd.Find.
// If the label is blank, the field name will be used.

// The method you name must be shared ("Shared by components and host database"):
//   Foundation runs it from the component, which cannot see a method that is not.

// Access: Private

// Parameters: 
//   $inPosition_i : Longint : The position
//   $label_t : Text : The label
//   $method_t : Text : The method
//   $inField_ptr : Pointer : The field (optional)
//   $inFieldType_i : Longint : The field's type (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 20, 2003
// Mod by Wayne Stewart, 2017-03-14 - Support for object field
// Modified by Wayne Stewart, 2018-04-16 - Removed incomplete support of object fields
// 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable call 
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPosition_i : Integer; $label_t : Text; $method_t : Text; $inField_ptr : Pointer; $inFieldType_i : Integer)

var $position_i; $fieldType_i; $fieldLength_i; $CurrPath_i : Integer
var $fieldIndexed_b : Boolean
ARRAY TEXT($AttributePath_at; 0)

Fnd_Find_Init

$position_i:=$inPosition_i
Fnd.Find.FieldName_t:=$label_t
Fnd.Find.Field_ptr:=Null  // Otherwise the field will be nil, which is okay.
$fieldType_i:=0

If (Count parameters>=4)
	Fnd.Find.Field_ptr:=$inField_ptr
	If (Fnd.Find.FieldName_t="")
		Fnd.Find.FieldName_t:=Fnd_VS_FieldName($inField_ptr)
	End if 
	
	If (Count parameters>=5)
		$fieldType_i:=$inFieldType_i
	Else 
		GET FIELD PROPERTIES($inField_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b)
	End if 
End if 

Case of 
	: ($position_i<1)
		$position_i:=1
	: ($position_i>(Fnd.Find.Fields_c.length+1))
		$position_i:=Fnd.Find.Fields_c.length+1
End case 

// Mod by Wayne Stewart, 2017-03-20 - Handle Object Fields
If ($fieldType_i#Is object)  //  First of all the old code
	Fnd.Find.FieldNames_c.insert($position_i-1; Fnd.Find.FieldName_t)  // The collections are 0-based.
	Fnd.Find.Fields_c.insert($position_i-1; Fnd.Find.Field_ptr)
	Fnd.Find.FieldTypes_c.insert($position_i-1; $fieldType_i)
	Fnd.Find.MethodNames_c.insert($position_i-1; $method_t)
	
Else 
	
	//Fnd_Find_GetDistinctAttributes 
	
	//For ($CurrPath_i;1;Size of array($AttributePath_at))
	//If ($AttributePath_at{$CurrPath_i}="@[]")  //  This is an array, we don't want to include this
	//DELETE FROM ARRAY($AttributePath_at;$CurrPath_i)
	//DELETE FROM ARRAY($AttributePath_at;$CurrPath_i-1)
	//$CurrPath_i:=1
	//End if 
	
	//End for 
	
End if 
