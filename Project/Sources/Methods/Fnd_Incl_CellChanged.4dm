//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_CellChanged ($list_t : Text; $row_i : Integer; $columnName_t : Text)

// What an included list does when a changed cell is left. The listbox has already put
//   the new value into the row's entity. Calls the list's onCellChange with the entity,
//   the column's attribute path, the old value and the list; on True saves the entity,
//   with anything the callback changed on it, and redraws the row; on False puts the old
//   value back and saves nothing. A failed save goes to Fnd_Incl_SaveFailed.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $row_i : Integer : The row, 1 for the first
//   $columnName_t : Text : The column's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text; $row_i : Integer; $columnName_t : Text)

var $attribute_t : Text
var $state_o; $entity_e; $stored_e; $column_o; $candidate_o; $status_o : Object
var $old_v : Variant

$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	For each ($candidate_o; $state_o.columns)
		If (Fnd_Incl_ColumnName($list_t; $candidate_o.fo_field)=$columnName_t)
			$column_o:=$candidate_o
		End if
	End for each

	If (($column_o#Null) && ($row_i>0) && ($row_i<=$state_o.records.length))
		// The entity the listbox edited is its current item: reading records[] again gives
		//   another entity object, without the change
		If (($state_o.currentItem#Null) && (Num($state_o.position)=$row_i))
			$entity_e:=$state_o.currentItem
		Else
			$entity_e:=$state_o.records[$row_i-1]
		End if
		$attribute_t:=$column_o.fo_field

		// The value On Before Data Entry saw; without one, what is on disk
		If (($state_o.editing#Null) && ($state_o.editing.row=$row_i) && ($state_o.editing.attribute=$attribute_t))
			$old_v:=$state_o.editing.oldValue
		Else
			$stored_e:=ds[$state_o.dataClass].get($entity_e.getKey())
			If ($stored_e#Null)
				$old_v:=$stored_e[$attribute_t]
			End if
		End if
		$state_o.editing:=Null

		If (Fnd_Incl_Callback(String($state_o.options.onCellChange); New object("entity"; $entity_e; "attribute"; $attribute_t; "oldValue"; $old_v; "list"; $state_o)))
			$status_o:=Fnd_Incl_SaveEntity($entity_e)
			If (Not($status_o.success))
				Fnd_Incl_SaveFailed($list_t; $entity_e; $status_o)
			End if

		Else
			$entity_e[$attribute_t]:=$old_v
		End if

		$state_o.records:=$state_o.records  // Redraws the row, with whatever the callback changed
	End if
End if
