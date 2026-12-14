//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ColumnName ($list_t : Text; $field_t : Text {; $listBox_t : Text}) --> $columnName_t : Text

// The object name of an included list's column, as Fnd_Out_InsertColumn names it when
//   given the list name. The listbox is the subform's "List" unless another is named
//   (Fnd_Slct's dialog names its own).

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $field_t : Text : The column's fo_field
//   $listBox_t : Text : The listbox's object name (optional, default "List")

// Returns:
//   $columnName_t : Text : The column's object name

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-14 - Optional listbox name, for Fnd_Slct
// ----------------------------------------------------

#DECLARE($list_t : Text; $field_t : Text; $listBox_t : Text)->$columnName_t : Text

If (Count parameters>=3)
	$columnName_t:=$listBox_t+"_"+Fnd_Out_ColumnObjectName($field_t)+"_Col"
Else
	$columnName_t:="List_"+Fnd_Out_ColumnObjectName($field_t)+"_Col"  // As Fnd_Out_InsertColumn names it in the subform's listbox, List
End if
