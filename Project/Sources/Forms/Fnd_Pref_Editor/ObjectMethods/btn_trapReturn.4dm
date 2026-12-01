// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.btn_trapReturn

// On Clicked only, so no event test.
// Return and Enter are not the same key on the Mac: btn_save is the default
//   button and answers Enter, and this off-form twin answers Return. It sits
//   just below the form's visible boundary - the anchor is btn_save with a
//   20 pixel bottom margin - so it can never be reached with the mouse, but
//   is still where the form editor will show it. The entry fields disable it
//   while they have the focus so Return goes to the field.

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

Fnd_Pref_EditorSave
Fnd_Pref_EditorRetireLegacy
