// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.input_valueText

// The text and number editor. A change is applied to the row at once; the
//   focus events gate the Return trap so Return stays typable in a field.

// Created by Wayne Stewart (Claude) on 2026-08-16
// ----------------------------------------------------

Case of

	: (Form event code=On Data Change)
		Fnd_Pref_EditorApply

	: (Form event code=On Getting Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; False)

	: (Form event code=On Losing Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; True)

End case
