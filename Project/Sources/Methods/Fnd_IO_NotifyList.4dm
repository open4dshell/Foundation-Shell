//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_NotifyList (->table)

// Tells the Fnd_Out list's window (Fnd.IO.listWindow) that the table's current record was saved.
//   Sends {tableNumber; key}, key being the primary key value; nothing is sent if the key cannot be found.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table whose current record was saved

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-11-27)
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)

var $dataClass_o; $info_o : Object
var $pk_t; $oldHandler_t : Text
var $field_ptr : Pointer
var $fieldNumber_i : Integer

// The list's process finds the row again by primary key: neither an entity nor a record number survives the trip.
$oldHandler_t:=Method called on error
ON ERR CALL("Fnd_Gen_SilentError")
$dataClass_o:=ds[Table name($table_ptr)]

If ($dataClass_o#Null)
	$pk_t:=$dataClass_o.getInfo().primaryKey
	$fieldNumber_i:=$dataClass_o[$pk_t].fieldNumber
End if 
ON ERR CALL($oldHandler_t)

If ($fieldNumber_i>0)
	$field_ptr:=Field(Table($table_ptr); $fieldNumber_i)
	$info_o:=New object("tableNumber"; Table($table_ptr); "key"; $field_ptr->)
End if 

If ($info_o#Null)
	CALL FORM(Fnd.IO.listWindow; "Fnd_Rec_AddToEntitySelection"; $info_o)
End if 
