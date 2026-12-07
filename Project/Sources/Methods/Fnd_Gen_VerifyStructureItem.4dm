//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_VerifyStructureItem (component; table or field name; field type{; indexed}) --> Pointer

// Makes sure the required field exists. If not, the developer is notified.

// Access: Shared

// Parameters: 
//   $component_t : Text :The component prefix
//   $fieldName_t : Text : The required table or field name
//   $inFieldType_i : Longint : The expected field type
//   $inIndexed_b : Boolean : The field should be indexed? (optional)

// Returns: 
//   $field_ptr : Pointer : A pointer to the field

// Created by Dave Batton on Feb 7, 2006
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($component_t : Text; $fieldName_t : Text; $inFieldType_i : Integer; $inIndexed_b : Boolean)->$field_ptr : Pointer

var $oldErrorHandler_t : Text
var $fieldType_i : Integer
var $indexed_b : Boolean

$fieldType_i:=0
$indexed_b:=False

If (Count parameters>=3)
	$fieldType_i:=$inFieldType_i
	If (Count parameters>=4)
		$indexed_b:=$inIndexed_b
	End if 
End if 

Fnd_Gen_Init  // Builds Fnd.Gen, which the EXECUTE FORMULA below assigns into

$oldErrorHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
Error:=0

EXECUTE FORMULA("Fnd.Gen.Field_ptr:=->"+$fieldName_t)

If (Error=0)
	If ($fieldName_t#"@]")  // Make sure it's a field, not a table.
		If ($fieldType_i=Type(Fnd.Gen.Field_ptr->))
			If ($indexed_b)
				SET INDEX(Fnd.Gen.Field_ptr->; True; *)  // *=asynchronous
			End if 
			
		Else 
			Fnd_Gen_BugAlert(Current method name; "The "+$fieldName_t+" field is set to a data type of "+String(Type(Fnd.Gen.Field_ptr->))+" rather than to the expected type of "+String($fieldType_i)+".")
		End if 
	End if 
	
Else 
	If ($fieldName_t="@]")  // It's a table
		Fnd_Gen_BugAlert(Current method name; "The "+$component_t+" component requires a table that does not exist: "+$fieldName_t)
	Else 
		Fnd_Gen_BugAlert(Current method name; "The "+$component_t+" component requires a field that does not exist: "+$fieldName_t)
	End if 
	ON ERR CALL($oldErrorHandler_t)
	ABORT  // Give up. Otherwise we'll display an error message for every missing field, which could be a lot of error messages.
End if 

ON ERR CALL($oldErrorHandler_t)


$field_ptr:=Fnd.Gen.Field_ptr
