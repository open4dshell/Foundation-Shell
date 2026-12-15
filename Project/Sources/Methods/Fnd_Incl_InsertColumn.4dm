//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_InsertColumn ($list_t : Text; $column_o : Object; $position_i : Integer)

// Puts one column definition onto an included listbox, at its saved width, enterable
//   when the definition says so.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $column_o : Object : The column definition (Fnd_Grid_ColumnDef)
//   $position_i : Integer : The column position to insert at

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text; $column_o : Object; $position_i : Integer)

Fnd_Grid_InsertColumn($column_o; $position_i; "List")  // The listbox in the list's subform; its columns are named after it
LISTBOX SET COLUMN WIDTH(*; Fnd_Grid_ColumnName($list_t; $column_o.fo_field); $column_o.fo_width; $column_o.fo_minWidth; $column_o.fo_maxWidth)
OBJECT SET ENTERABLE(*; Fnd_Grid_ColumnName($list_t; $column_o.fo_field); Bool($column_o.fo_enterable))  // Fnd_Grid_InsertColumn makes every column read-only
