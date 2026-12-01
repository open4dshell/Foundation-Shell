// ----------------------------------------------------
// Object Method: Fnd_Out_ManageLayouts.btn_delete

// On Clicked only, so no event test.
// Confirms and deletes the ticked rows, then rebuilds the list in place.

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

If (Fnd_Out_ManageDelete(Form.rows; Form.changes))
	Fnd_Out_ManageRefresh
End if
