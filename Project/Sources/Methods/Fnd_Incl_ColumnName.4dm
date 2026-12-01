//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ColumnName ($list_t : Text; $field_t : Text) --> $columnName_t : Text

// The object name of an included list's column, as Fnd_Out_InsertColumn names it when
//   given the list name.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $field_t : Text : The column's fo_field

// Returns:
//   $columnName_t : Text : The column's object name

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text; $field_t : Text)->$columnName_t : Text

$columnName_t:="List_"+Fnd_Out_ColumnObjectName($field_t)+"_Col"  // As Fnd_Out_InsertColumn names it in the subform's listbox, List
