//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_IDFieldPtr (->table) --> Pointer

// Returns a pointer to the specified table's ID field.  Displays a bug alert if
//   no ID field is found or specified by the hook.

// Access: Private

// Parameters: 
//   $table_ptr : Pointer : The table in question.

// Returns: 
//   $keyField_ptr : Pointer : A pointer to the table's key field

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Feb 15, 2005
//   We no longer bother calling the Virtual Structure component to display the BugAlert.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$keyField_ptr : Pointer

var $firstField_ptr; $hookField_ptr : Pointer
var $fieldType_i; $fieldLength_i : Integer
var $indexed_b : Boolean


$firstField_ptr:=Field(Table($table_ptr); 1)  // Get information about the first field of the table.
GET FIELD PROPERTIES($firstField_ptr; $fieldType_i; $fieldLength_i; $indexed_b)
If (($fieldType_i=Is longint) & ($indexed_b))
	$keyField_ptr:=$firstField_ptr
End if 

// Give the developer a chance to override this default field.
If (Fnd_Shell_DoesMethodExist("Fnd_Hook_SqNo_SetIDField")=1)
	EXECUTE METHOD("Fnd_Hook_SqNo_SetIDField"; $hookField_ptr; $table_ptr)
	If (Not(Is nil pointer($hookField_ptr)))
		$keyField_ptr:=$hookField_ptr
	End if 
End if 

If (Is nil pointer($keyField_ptr))
	Fnd_Gen_BugAlert(Current method name; "No key field has been specified in the Fnd_Hook_SqNo_SetIDField method for the ["+Table name($table_ptr)+"] table.")  // DB050215 - Modified
End if 
