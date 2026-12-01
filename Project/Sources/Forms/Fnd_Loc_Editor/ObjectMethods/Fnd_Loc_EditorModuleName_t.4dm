// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorGroupName_t


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of
	: (Form event code=On After Keystroke)
		If (Form.ModulePos_i>0)  // The input is not enterable until a module is chosen; the guard keeps an empty list safe.
			Form.Modules_c[Form.ModulePos_i-1]:=Get edited text
			Form.Modules_c:=Form.Modules_c  // Refreshes the list box.
		End if

	: (Form event code=On Data Change)
		If (Form.ModulePos_i>0)
			Form.Modules_c[Form.ModulePos_i-1]:=Form.ModuleName_t
			Form.Modules_c:=Form.Modules_c  // Refreshes the list box.
		End if

		If (Form.Groups_c.length=0)  // If this is an empty list, see if we just gave this the name of an existing list.

			Fnd_Loc_Editor_ClickOnGroupList
		Else
			Form.ModuleModified_b:=True
		End if
End case
