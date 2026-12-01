// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorStringEN_t


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of
	: (Form event code=On Data Change)
		Form.StringsEN_c[Form.GroupPos_i-1][Form.CodePos_i-1]:=Form.StringEN_t
		Form.ModuleModified_b:=True
End case
