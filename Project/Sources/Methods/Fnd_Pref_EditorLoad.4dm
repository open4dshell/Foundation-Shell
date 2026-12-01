//%attributes = {"invisible":true,"folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_EditorLoad

// Puts the preference rows onto the Form object for the editor's list box, and
//   resets what a reload invalidates.

// The rows themselves are built by Fnd_Pref_EditorRows, which needs no form and
//   can therefore be checked on its own. Form.allPreferences holds the full,
//   unfiltered set; Fnd_Pref_EditorFilter derives Form.preferences from it and
//   clears the selection, since the collection the selection pointed into has
//   been replaced.

// Access: Private

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-15
// ----------------------------------------------------

Form.allPreferences:=Fnd_Pref_EditorRows(Num(Form.scopeMode))

// What the rows were built from, so tab_scope can put the tab back when the
//   user declines to discard unsaved edits.
Form.loadedMode:=Form.scopeMode

Fnd_Pref_EditorFilter
