//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_LayoutSave ($list_t : Text)

// Saves an included list's layout, the columns' order and widths and the sort, as a
//   local preference on this machine (Fnd_Pref_Local), keyed by the form, the list and
//   its relation path. Fnd_Incl_Attach reads it back the next time the list is attached
//   to that path. Called when the user resizes or moves a column, or sorts.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $state_o; $layout_o; $column_o : Object

$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	If (String($state_o.layoutKey)#"")
		$layout_o:=New object("columns"; New collection; "sortBy"; $state_o.sortBy)
		For each ($column_o; $state_o.columns)
			$layout_o.columns.push(New object("field"; $column_o.fo_field; "width"; $column_o.fo_width))
		End for each

		Fnd_Pref_SetObject($state_o.layoutKey; $layout_o; Fnd_Pref_Local)
		$state_o.layout:=$layout_o
	End if
End if
