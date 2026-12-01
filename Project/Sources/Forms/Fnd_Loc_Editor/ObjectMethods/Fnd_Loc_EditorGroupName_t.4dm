// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorGroupName_t


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of
	: (Form event code=On After Keystroke)
		Form.Groups_c[Form.GroupPos_i-1]:=Get edited text
		Form.Groups_c:=Form.Groups_c  // Refreshes the list box.

	: (Form event code=On Data Change)
		Form.Groups_c[Form.GroupPos_i-1]:=Form.GroupName_t
		Form.Groups_c:=Form.Groups_c  // Refreshes the list box.
		Form.ModuleModified_b:=True
End case
