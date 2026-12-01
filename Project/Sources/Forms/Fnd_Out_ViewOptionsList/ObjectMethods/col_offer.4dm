// ----------------------------------------------------
// Object Method: col_offer (Show Columns offer checkbox column, developer mode)

// On Data Change: the click has already toggled col_offer{row}.
//   Send "offer" with the candidate's path and the new value, as the grid's
//   chk_offer_template did; Fnd_Out_ViewOptionsApply turns it into an
//   Fnd_Out_OfferField / Fnd_Out_HideField rule.

// Created by Wayne Stewart (Claude) on 2026-09-17
//     FND-72 hierarchical listbox variant
// ----------------------------------------------------

var $column_i; $row_i : Integer
var $offer_ptr : Pointer
var $candidate_o : Object

// This method runs in the palette form, so Object named resolves there.
$offer_ptr:=OBJECT Get pointer(Object named; "col_offer")
LISTBOX GET CELL POSITION(*; "lb_columns"; $column_i; $row_i)

If ($row_i>0)
	$candidate_o:=Form.candidates[Form.voIndexes[$row_i-1]]
	$candidate_o.offered:=$offer_ptr->{$row_i}
	Fnd_Out_ViewOptionsSend("offer"; New object("path"; $candidate_o.fo_field; "offered"; $offer_ptr->{$row_i}))
End if
