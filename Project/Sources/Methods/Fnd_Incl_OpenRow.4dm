//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_OpenRow ($list_t : Text; $entity_e : Object)

// Opens one of an included list's rows in the children's input form, as the list's open
//   mode says (Fnd_Incl_OpenMode): in a process of its own, or in a modal window in front
//   of the parent (Fnd_Incl_OpenModal). Either way the record's Next and Previous buttons
//   page through the rows the list is showing. An inert list does nothing.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $entity_e : Object : The row's entity

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text; $entity_e : Object)

var $index_i : Integer
var $mode_t : Text
var $table_ptr : Pointer
var $state_o : Object

$state_o:=Fnd_Incl_List($list_t)

If (($state_o#Null) && ($entity_e#Null))
	$mode_t:=Fnd_Incl_OpenMode($state_o)

	If ($mode_t#"none")
		$index_i:=$entity_e.indexOf($state_o.records)

		Case of
			: ($index_i<0)  // Not one of the list's rows

			: ($mode_t="modal")
				Fnd_Incl_OpenModal($list_t; $index_i)

			Else
				// The rows become the table's selection, which Fnd_IO_DisplayRecord hands to the new
				//   process for its navigation. The children's table is never the form's own here.
				$table_ptr:=Table($state_o.tableNum)
				USE ENTITY SELECTION($state_o.records)
				GOTO SELECTED RECORD($table_ptr->; $index_i+1)
				Fnd_IO_DisplayRecord($table_ptr)  // Unloads the record again before the new process loads it
		End case
	End if
End if
