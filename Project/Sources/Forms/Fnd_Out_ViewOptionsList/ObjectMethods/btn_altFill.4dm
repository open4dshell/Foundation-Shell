// ----------------------------------------------------
// Object Method: btn_altFill (Alternate background color swatch)

// Click picks the list's alternate-row background color with the system
//   color picker. Option/Alt-click clears the override and returns to the
//   form's own color (a negative color is Fnd_Out_ViewOptionsApply's "clear").

// Created by Wayne Stewart (Claude) on 2026-09-18
// ----------------------------------------------------

var $color_i : Integer

If (Macintosh option down)

	Fnd_Out_ViewOptionsSend("apply"; New object("altFillColor"; -1))

Else

	// Opens on what the swatch shows - see Fnd_Out_ViewOptionsRedraw
	$color_i:=0x00FFFFFF
	Case of
		: (Form.state.altFillColor#Null)
			$color_i:=Form.state.altFillColor
		: (Value type(Form.state.defaultAltFill)=Is real) && (Form.state.defaultAltFill>0)
			$color_i:=Form.state.defaultAltFill
	End case

	$color_i:=Select RGB color($color_i; "Alternate background")

	If (OK=1)
		Fnd_Out_ViewOptionsSend("apply"; New object("altFillColor"; $color_i))
	End if

End if
