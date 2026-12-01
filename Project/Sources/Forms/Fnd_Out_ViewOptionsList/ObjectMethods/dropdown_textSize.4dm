// ----------------------------------------------------
// Object Method: dropdown_textSize (Text size popup)

// A listed size applies at once. "Custom…" (or "11 ❨custom❩" when that size is in force; always the last entry, added by
//   Fnd_Out_ViewOptionsRedraw) asks for a size through the list's own process
//   ("customTextSize"); a cancel or a size outside 6-72 republishes, which
//   puts the popup back on the size in force.

// Created by Wayne Stewart (Claude) on 2026-09-15
//     FND-72 Phase B2
// ----------------------------------------------------

var $choice_t : Text

$choice_t:=Form.textSizeChoice.values[Form.textSizeChoice.index]

If (Form.textSizeChoice.index=(Form.textSizeChoice.values.length-1))  // The last entry is Custom…, or the custom size in force
	Fnd_Out_ViewOptionsSend("customTextSize")
Else
	Fnd_Out_ViewOptionsSend("apply"; New object("textSize"; Num($choice_t)))
End if
