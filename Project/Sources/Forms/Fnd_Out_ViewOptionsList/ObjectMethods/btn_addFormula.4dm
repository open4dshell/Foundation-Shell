// ----------------------------------------------------
// Object Method: btn_addFormula ("Add Formula…", "Edit Formula…" or "New Custom Formula…")

// Asks the list window to open 4D's formula editor. It must not be opened
//   from here: a palette floats above every dialog, the editor would open
//   behind it where nothing can reach it, and 4D has to be force quit.
//   Fnd_Out_ViewOptionsApply ("editFormula") hides the palette, runs the
//   editor, asks for a column title and adds the formula. With a column
//   highlighted the editor opens on its formula: what comes back replaces it
//   when it is one the user added, and is a new custom column when it is a
//   field or a declared formula (which are never redefined).

// Created by Wayne Stewart (Claude) on 2026-09-20
// ----------------------------------------------------

If (Form.colField#"")  // A column is highlighted
	Fnd_Out_ViewOptionsSend("editFormula"; New object("field"; Form.colField; "formula"; Form.colFormulaOriginal; "isUser"; Bool(Form.colIsUser); "defaultTitle"; (Form.colBaseTitle+" (custom)")))
Else
	Fnd_Out_ViewOptionsSend("editFormula"; New object("field"; ""; "formula"; ""))
End if
