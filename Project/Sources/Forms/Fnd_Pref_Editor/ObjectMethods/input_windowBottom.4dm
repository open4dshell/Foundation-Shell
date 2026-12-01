// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.input_windowBottom

// One of the four window rectangle coordinates. The object name is passed on
//   so a rejected coordinate can be given the caret back; the focus events
//   gate the Return trap so Return validates the field instead of saving.

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

Case of

	: (Form event code=On Data Change)
		Fnd_Pref_EditorWindow("input_windowBottom")

	: (Form event code=On Getting Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; False)

	: (Form event code=On Losing Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; True)

End case
