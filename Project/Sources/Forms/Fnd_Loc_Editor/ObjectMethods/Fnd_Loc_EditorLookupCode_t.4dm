// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorLookupCode_t


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of
	: (Form event code=On After Keystroke)
		Form.Codes_c[Form.CodePos_i-1]:=Get edited text
		Form.Codes_c:=Form.Codes_c  // Refreshes the list box.

	: (Form event code=On Data Change)
		Form.GroupCodes_c[Form.GroupPos_i-1][Form.CodePos_i-1]:=Form.LookupCode_t
		Form.Codes_c[Form.CodePos_i-1]:=Form.LookupCode_t
		Form.Codes_c:=Form.Codes_c  // Refreshes the list box.
		Form.ModuleModified_b:=True
End case
