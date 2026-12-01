// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorDeleteCodeButton_i


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $element_i : Integer

Case of
	: (Form event code=On Clicked)
		CONFIRM("Are you sure you want to delete this lookup code?  This cannot be undone."; "Delete")

		If (OK=1)
			$element_i:=Form.CodePos_i-1  // 0-based.

			Form.Codes_c.remove($element_i)
			Form.Codes_c:=Form.Codes_c  // Refreshes the list box.
			Form.GroupCodes_c[Form.GroupPos_i-1].remove($element_i)
			Form.StringsEN_c[Form.GroupPos_i-1].remove($element_i)
			Form.StringsXX_c[Form.GroupPos_i-1].remove($element_i)

			Form.ModuleModified_b:=True

			Form.CodePos_i:=0
			LISTBOX SELECT ROW(*; "Fnd_Loc_EditorCodes_at"; 0; lk remove from selection)
			Fnd_Loc_Editor_ClickOnCodesList
		End if
End case
