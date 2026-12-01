//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FillLastColumn ({$list_t : Text})

// Lays an included list's columns out against the listbox's current width: every column
//   gets its own width, and the last is widened by whatever space is left, so the columns
//   reach the right edge. When they don't fit, nothing is squeezed: the listbox scrolls
//   sideways. With no list named, lays out every list attached to the form.

// The stretched width of the last column is never recorded as its own.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $name_t : Text
var $total_i; $gap_i; $horizontal_i; $vertical_i : Integer
var $left_i; $top_i; $right_i; $bottom_i : Integer
var $state_o; $column_o : Object

If (Count parameters=0)
	If (Form#Null)
		If (Form.Fnd_Incl#Null)
			For each ($name_t; Form.Fnd_Incl)
				EXECUTE METHOD IN SUBFORM($name_t; "Fnd_Incl_FillLastColumn"; *; $name_t)  // Each list is in its subform
			End for each
		End if
	End if

Else
	$state_o:=Fnd_Incl_List($list_t)

	If ($state_o#Null)
		// On Resize can come before On Load has built the columns of a fresh listbox
		If (($state_o.columns.length>0) && (LISTBOX Get number of columns(*; "List")=$state_o.columns.length))
			For each ($column_o; $state_o.columns)  // In the order shown: see Fnd_Incl_ReadLayout
				LISTBOX SET COLUMN WIDTH(*; Fnd_Incl_ColumnName($list_t; $column_o.fo_field); $column_o.fo_width)
				$total_i:=$total_i+$column_o.fo_width
			End for each

			OBJECT GET COORDINATES(*; "List"; $left_i; $top_i; $right_i; $bottom_i)
			OBJECT GET SCROLLBAR(*; "List"; $horizontal_i; $vertical_i)
			$gap_i:=($right_i-$left_i)-$total_i-Choose($vertical_i#0; 15; 0)  // 15: the vertical scroll bar

			If ($gap_i>0)
				$column_o:=$state_o.columns[$state_o.columns.length-1]
				LISTBOX SET COLUMN WIDTH(*; Fnd_Incl_ColumnName($list_t; $column_o.fo_field); $column_o.fo_width+$gap_i)
			End if
		End if
	End if
End if
