//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_FillLastColumn

// Lays the Select listbox's columns out against its width: every column gets its own
//   width and the last is widened by whatever space is left, so the columns reach the
//   right edge. When they do not fit nothing is squeezed: the listbox scrolls sideways.
//   The stretched width is never recorded as the column's own. Runs in the Select form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

var $total_i; $gap_i; $horizontal_i; $vertical_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $column_o : Object

If ((Form.columns.length>0) && (LISTBOX Get number of columns(*; "Fnd_Slct_List")=Form.columns.length))  // On Resize can come before the columns are built
	For each ($column_o; Form.columns)  // In the order shown: see Fnd_Slct_ReadLayout
		LISTBOX SET COLUMN WIDTH(*; Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List"); $column_o.fo_width)
		$total_i:=$total_i+$column_o.fo_width
	End for each

	OBJECT GET COORDINATES(*; "Fnd_Slct_List"; $left_i; $top_i; $right_i; $bottom_i)
	OBJECT GET SCROLLBAR(*; "Fnd_Slct_List"; $horizontal_i; $vertical_i)
	$gap_i:=($right_i-$left_i)-$total_i-Choose($vertical_i#0; 15; 0)  // 15: the vertical scroll bar

	If ($gap_i>0)
		$column_o:=Form.columns[Form.columns.length-1]
		LISTBOX SET COLUMN WIDTH(*; Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List"); $column_o.fo_width+$gap_i)
	End if
End if
