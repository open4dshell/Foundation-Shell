//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FillLastColumn

// Lays the columns of "Fnd_Out_ListBox" out against its current width:
//   every visible column gets its own width, and the last visible one is
//   widened by whatever space is left so the columns reach the right edge.
//   When they don't fit, nothing is squeezed - the listbox scrolls sideways.
//   Runs in the list's own form context.

// A column's own width is kept in Form.columnWidths, by column object
//   name. A column not yet there is recorded at the width it has now, so
//   call this after inserting or replaying columns; after the user drags a
//   column, record the new width there first (Fnd_Out_ListBoxMethod does).
//   The stretched width of the last column is never recorded.
//
// Call it only once Form.columnsReady is set, which Fnd_Out_FormMethod's
//   (0-On Load) pass does after applying the widths. Before that the columns
//   still measure the insert default, and recording that is FND-91.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-20
// ----------------------------------------------------

#DECLARE()

var $column_i; $total_i; $gap_i; $horizontal_i; $vertical_i : Integer
var $left_i; $top_i; $right_i; $bottom_i : Integer
var $lastColumn_t; $name_t : Text

ARRAY TEXT($columnNames_at; 0)
ARRAY TEXT($headerNames_at; 0)
ARRAY POINTER($columnVars_aptr; 0)
ARRAY POINTER($headerVars_aptr; 0)
ARRAY BOOLEAN($visibleColumns_ab; 0)
ARRAY POINTER($styles_aptr; 0)

LISTBOX GET ARRAYS(*; "Fnd_Out_ListBox"; $columnNames_at; $headerNames_at; \
	$columnVars_aptr; $headerVars_aptr; $visibleColumns_ab; $styles_aptr)

If (Form.columnWidths=Null)
	Form.columnWidths:=New object
End if

For ($column_i; 1; Size of array($columnNames_at))
	If ($visibleColumns_ab{$column_i})

		$name_t:=$columnNames_at{$column_i}
		If (Form.columnWidths[$name_t]=Null)
			Form.columnWidths[$name_t]:=LISTBOX Get column width(*; $name_t)
		End if

		// Back to its own width - it may have been the stretched last
		//   column until another was added or shown after it.
		If ($lastColumn_t#"")
			LISTBOX SET COLUMN WIDTH(*; $lastColumn_t; Form.columnWidths[$lastColumn_t])
		End if

		$total_i:=$total_i+Form.columnWidths[$name_t]
		$lastColumn_t:=$name_t

	End if
End for

OBJECT GET COORDINATES(*; "Fnd_Out_ListBox"; $left_i; $top_i; $right_i; $bottom_i)
OBJECT GET SCROLLBAR(*; "Fnd_Out_ListBox"; $horizontal_i; $vertical_i)

$gap_i:=($right_i-$left_i)-$total_i-Choose($vertical_i#0; 15; 0)  // 15: the vertical scroll bar

If ($lastColumn_t#"")
	LISTBOX SET COLUMN WIDTH(*; $lastColumn_t; Form.columnWidths[$lastColumn_t]+Choose($gap_i>0; $gap_i; 0))
End if
