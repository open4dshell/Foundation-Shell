// ----------------------------------------------------
// Form Method: Fnd_Pref_Editor

// On Load setup only. Everything else lives on the objects, and the shared
//   machinery (menu bar, close box as Cancel, close-all and quit) is
//   Fnd_Gen_FormMethod's.

// State is the Form object:
//   Form.allPreferences     every row, built by Fnd_Pref_EditorRows
//   Form.preferences        the filtered subset shown by the list box
//   Form.filter             the text typed into the filter field
//   Form.currentPreference  the selected row, or Null
//   Form.editValue/editBool/editObject  the editor pages' bound values
//   Form.scopeMode          the tab: 1 Local, 2 Server, 3 Shared
//   Form.loadedMode         the mode Form.allPreferences was built from

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

Case of

	: (Form event code=On Load)

		OBJECT SET TITLE(*; "btn_delete"; "Delete")
		OBJECT SET TITLE(*; "btn_saveNow"; "Apply")
		OBJECT SET TITLE(*; "btn_cancel"; "Cancel")
		OBJECT SET TITLE(*; "btn_save"; "Save")

		// The object page edits JSON, so it reads best in a fixed-pitch face.
		If (Is Windows)
			OBJECT SET FONT(*; "input_valueObject"; "Consolas")
		Else
			OBJECT SET FONT(*; "input_valueObject"; "Menlo")
		End if

		// Local is where a user's own preferences live, so that is the mode the
		//   editor opens in.
		Form.scopeMode:=1

		Fnd_Pref_EditorLoad

		// Nothing is selected yet: the neutral page, and the one control that
		//   acts on a selection starts disabled.
		FORM GOTO PAGE(1)
		OBJECT SET ENABLED(*; "btn_delete"; False)

End case

Fnd_Gen_FormMethod
