// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.btn_saveNow

// On Clicked only, so no event test.
// Saves without dismissing: write the edits through, then reload so the rows
//   show as clean.

// Created by Wayne Stewart (Claude) on 2026-08-16
// ----------------------------------------------------

Fnd_Pref_EditorSave
Fnd_Pref_EditorLoad
FORM GOTO PAGE(1)
OBJECT SET ENABLED(*; "btn_delete"; False)
