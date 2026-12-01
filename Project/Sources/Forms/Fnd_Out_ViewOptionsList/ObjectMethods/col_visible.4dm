// ----------------------------------------------------
// Object Method: col_visible (Show Columns visibility checkbox column)

// On Data Change: the click has already toggled col_visible{row}.
//   Copy it onto the matching candidate (Form.voIndexes maps the array
//   row back to Form.candidates) and send "apply", exactly as the grid's
//   chk_template did. The row from LISTBOX GET CELL POSITION is the array
//   row, not the displayed one, so collapsed groups above don't shift it.

// Created by Wayne Stewart (Claude) on 2026-09-17
//     FND-72 hierarchical listbox variant
// ----------------------------------------------------

var $column_i; $row_i : Integer
var $visible_ptr : Pointer

// This method runs in the palette form, so Object named resolves there.
$visible_ptr:=OBJECT Get pointer(Object named; "col_visible")
LISTBOX GET CELL POSITION(*; "lb_columns"; $column_i; $row_i)

If ($row_i>0)
	Form.candidates[Form.voIndexes[$row_i-1]].fo_visible:=$visible_ptr->{$row_i}
	Fnd_Out_ViewOptionsSend("apply")
End if
