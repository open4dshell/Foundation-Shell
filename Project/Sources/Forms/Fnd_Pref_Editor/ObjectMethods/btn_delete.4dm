// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.btn_delete

// On Clicked only, so no event test.
// The removal itself confirms and reloads; here the selection-dependent state
//   is put back to nothing-selected.

// Created by Wayne Stewart (Claude) on 2026-08-16
// ----------------------------------------------------

Fnd_Pref_EditorRemove
FORM GOTO PAGE(1)
OBJECT SET ENABLED(*; "btn_delete"; False)
