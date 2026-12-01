// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorDeleteGroupButton_i


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupNumber_i : Integer

Case of
	: (Form event code=On Clicked)
		CONFIRM("Are you sure you want to delete this group?  This cannot be undone."; "Delete")

		If (OK=1)
			$groupNumber_i:=Form.GroupPos_i-1  // 0-based.

			Form.GroupCodes_c.remove($groupNumber_i)
			Form.StringsEN_c.remove($groupNumber_i)
			Form.StringsXX_c.remove($groupNumber_i)
			Form.Groups_c.remove($groupNumber_i)
			Form.Groups_c:=Form.Groups_c  // Refreshes the list box.

			Form.ModuleModified_b:=True

			Form.GroupPos_i:=0
			LISTBOX SELECT ROW(*; "Fnd_Loc_EditorGroups_at"; 0; lk remove from selection)
			Fnd_Loc_Editor_ClickOnGroupList
		End if
End case
