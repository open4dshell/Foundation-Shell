// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorAddGroupButton_i


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $groupDesc_t : Text
var $element_i : Integer

Case of
	: (Form event code=On Clicked)
		$groupDesc_t:="untitled group"

		$element_i:=Form.Groups_c.indexOf($groupDesc_t)  // 0-based; -1 if not found.
		If ($element_i=-1)
			Form.Groups_c.push($groupDesc_t)
			Form.Groups_c:=Form.Groups_c  // Refreshes the list box.
			$element_i:=Form.Groups_c.length-1
			Form.GroupCodes_c.push(New collection)
			Form.StringsEN_c.push(New collection)
			Form.StringsXX_c.push(New collection)

			Form.ModuleModified_b:=True  // So this change is saved.

		End if

		Form.GroupPos_i:=$element_i+1
		LISTBOX SELECT ROW(*; "Fnd_Loc_EditorGroups_at"; Form.GroupPos_i; lk replace selection)
		Fnd_Loc_Editor_ClickOnGroupList
End case
