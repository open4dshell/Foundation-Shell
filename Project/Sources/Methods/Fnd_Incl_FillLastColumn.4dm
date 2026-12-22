//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FillLastColumn ({$list_t : Text})

// Lays an included list out in its container: the buttons its options name in a row at the
//   bottom, the listbox in the rest. Then the columns, against the listbox's width: every
//   column gets its own width, and the last is widened by whatever space is left, so the columns
//   reach the right edge. When they don't fit, nothing is squeezed: the listbox scrolls
//   sideways. With no list named, lays out every list attached to the form.

// The stretched width of the last column is never recorded as its own.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-07 - Places the listbox and buttons too, so a list first shown
//   in a window that is not the form's own size fits its container
// Wayne Stewart (Claude), 2026-12-21 - Marks the list as laying out while it sets widths, and
//   records the widths it set, so its own On Column Resize events are not taken for the user's
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $name_t; $buttons_t; $button_t; $columnName_t : Text
var $total_i; $gap_i; $horizontal_i; $vertical_i : Integer
var $left_i; $top_i; $right_i; $bottom_i; $width_i; $height_i : Integer
var $state_o; $column_o : Object
var $any_b; $wasLayingOut_b : Boolean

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
		// LISTBOX SET COLUMN WIDTH fires On Column Resize inside the call. Fnd_Incl_ListBoxMethod
		//   ignores it while this is set; without that, Fnd_Incl_ReadLayout called back in here
		//   until 4D ran out of stack (seen 2026-12-21). Restored, not cleared, in case of nesting.
		$wasLayingOut_b:=Bool($state_o.layingOut)
		$state_o.layingOut:=True
		$state_o.setWidths:=New object  // Column name: the width set here, for Fnd_Incl_ReadLayout

		// Placed here, not once when the list is attached: a subform on a page not shown until now is
		//   loaded at the container's size, and then 4D applies the window's growth to its objects as well
		// The buttons the options name, in a row under the list
		$buttons_t:=" "+Lowercase(String($state_o.options.buttons))+" "
		OBJECT GET SUBFORM CONTAINER SIZE($width_i; $height_i)
		$left_i:=0
		For each ($button_t; New collection("Add"; "Edit"; "Delete"))
			If (Position(" "+Lowercase($button_t)+" "; $buttons_t)>0)
				OBJECT SET COORDINATES(*; $button_t; $left_i; $height_i-22; $left_i+28; $height_i)
				OBJECT SET VISIBLE(*; $button_t; True)
				$left_i:=$left_i+28
				$any_b:=True
			Else
				OBJECT SET VISIBLE(*; $button_t; False)
			End if
		End for each
		OBJECT SET COORDINATES(*; "List"; 0; 0; $width_i; $height_i-Choose($any_b; 26; 0))

		// On Resize can come before On Load has built the columns of a fresh listbox
		If (($state_o.columns.length>0) && (LISTBOX Get number of columns(*; "List")=$state_o.columns.length))
			For each ($column_o; $state_o.columns)  // In the order shown: see Fnd_Incl_ReadLayout
				$columnName_t:=Fnd_Grid_ColumnName($list_t; $column_o.fo_field)
				LISTBOX SET COLUMN WIDTH(*; $columnName_t; $column_o.fo_width)
				$state_o.setWidths[$columnName_t]:=$column_o.fo_width
				$total_i:=$total_i+$column_o.fo_width
			End for each

			OBJECT GET COORDINATES(*; "List"; $left_i; $top_i; $right_i; $bottom_i)
			OBJECT GET SCROLLBAR(*; "List"; $horizontal_i; $vertical_i)
			$gap_i:=($right_i-$left_i)-$total_i-Choose($vertical_i#0; 15; 0)  // 15: the vertical scroll bar

			If ($gap_i>0)
				$column_o:=$state_o.columns[$state_o.columns.length-1]
				$columnName_t:=Fnd_Grid_ColumnName($list_t; $column_o.fo_field)
				LISTBOX SET COLUMN WIDTH(*; $columnName_t; $column_o.fo_width+$gap_i)
				$state_o.setWidths[$columnName_t]:=$column_o.fo_width+$gap_i
			End if
		End if

		$state_o.layingOut:=$wasLayingOut_b
	End if
End if
