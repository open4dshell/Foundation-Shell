// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.tab_scope

// On Clicked only, so no event test.

// The tab chooses which store the list box reads - Local, this user's Server
//   preferences, or the Shared ones - and nothing else. It does not change the
//   form page: the editor pages are driven by the selected row's type, and a
//   tab control is only being used here as a three-way mode control.

// Rebuilding the rows discards edits held on them, so a dirty list asks first.

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

var $edited_c : Collection

$edited_c:=Form.allPreferences.query("edited = :1"; True)

If ($edited_c.length>0)
	CONFIRM("There are unsaved changes. Discard them?"; "Discard"; "Cancel")

	If (OK=0)
		// Put the tab back where it was and change nothing.
		Form.scopeMode:=Form.loadedMode
	End if

Else
	OK:=1
End if

If (OK=1)
	Fnd_Pref_EditorLoad
End if
