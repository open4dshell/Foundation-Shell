//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Source ($table_ptr : Pointer; $selection_t : Text; $given_b : Boolean) --> $records_es : Object

// The records the Select dialog starts with, as an entity selection, without changing
//   the table's current selection. "Empty" or empty text is no records, "Current" the
//   current selection, "All" every record, anything else the name of a set. A set that
//   does not exist is reported and gives Null.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table
//   $selection_t : Text : Empty, Current, All or a set name
//   $given_b : Boolean : False when the caller gave no selection, which means Current

// Returns:
//   $records_es : Object : The entity selection, or Null

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $selection_t : Text; $given_b : Boolean)->$records_es : Object

var $class_t; $saved_t; $oldHandler_t : Text
var $failed_b : Boolean

$class_t:=Table name($table_ptr)

Case of
	: (($given_b=False) | ($selection_t="Current"))
		$records_es:=Create entity selection($table_ptr->)

	: (($selection_t="Empty") | ($selection_t=""))
		$records_es:=ds[$class_t].newSelection()

	: ($selection_t="All")
		$records_es:=ds[$class_t].all()

	Else  // A set: used, read, and the selection put back
		$saved_t:="Fnd_Slct_"+String(Current process)
		COPY NAMED SELECTION($table_ptr->; $saved_t)

		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		Error:=0
		USE SET($selection_t)  // The one statement that can raise: error 39 for a set that does not exist
		$failed_b:=(Error#0)
		ON ERR CALL($oldHandler_t)

		If ($failed_b)
			Fnd_Gen_BugAlert("Fnd_Slct_Record"; "The set "+$selection_t+" does not exist.")
		Else
			$records_es:=Create entity selection($table_ptr->)
		End if

		USE NAMED SELECTION($saved_t)
		CLEAR NAMED SELECTION($saved_t)
End case
