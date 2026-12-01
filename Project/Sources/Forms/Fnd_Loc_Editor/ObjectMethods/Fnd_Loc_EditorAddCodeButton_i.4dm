// ----------------------------------------------------

// Object Method: ◊Fnd_Loc_EditorAddCodeButton_i


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $lookupCode_t : Text
var $element_i : Integer

Case of
	: (Form event code=On Clicked)
		$lookupCode_t:="untitled_code"

		$element_i:=Form.Codes_c.indexOf($lookupCode_t)  // 0-based; -1 if not found.
		If ($element_i=-1)
			Form.Codes_c.push($lookupCode_t)
			Form.Codes_c:=Form.Codes_c  // Refreshes the list box.
			$element_i:=Form.Codes_c.length-1
			Form.GroupCodes_c[Form.GroupPos_i-1].push($lookupCode_t)
			Form.StringsEN_c[Form.GroupPos_i-1].push("New Text")
			Form.StringsXX_c[Form.GroupPos_i-1].push("")

			Form.ModuleModified_b:=True  // So this change is saved.

		End if

		Form.CodePos_i:=$element_i+1
		LISTBOX SELECT ROW(*; "Fnd_Loc_EditorCodes_at"; Form.CodePos_i; lk replace selection)
		Fnd_Loc_Editor_ClickOnCodesList

		HIGHLIGHT TEXT(*; "Fnd_Loc_EditorLookupCode_t"; 1; MAXTEXTLENBEFOREV11)
End case
