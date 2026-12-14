//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_RecordNumber ($table_ptr : Pointer; $entity_e : Object) --> $recordNumber_i : Integer

// Makes the entity the table's current record, the only record in its selection as
//   GOTO RECORD does, and returns its record number. Returns No current record for a
//   Null entity or one from another table, leaving the selection as it is.

// Access: Private

// Parameters:
//   $table_ptr : Pointer : The table, in the classic language
//   $entity_e : Object : The entity

// Returns:
//   $recordNumber_i : Integer : The record number, or No current record

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $entity_e : Object)->$recordNumber_i : Integer

var $class_t : Text
var $one_es : Object

$recordNumber_i:=No current record

If ($entity_e#Null)
	$class_t:=Table name($table_ptr)

	If ($entity_e.getDataClass().getInfo().name=$class_t)
		// The entity as a selection of one: no query on the primary key, whatever its type
		$one_es:=ds[$class_t].newSelection().add($entity_e)
		USE ENTITY SELECTION($one_es)
		FIRST RECORD($table_ptr->)
		$recordNumber_i:=Record number($table_ptr->)
	End if
End if
