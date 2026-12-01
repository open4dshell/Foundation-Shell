// ----------------------------------------------------
// Object Method: Fnd_Pref_Editor.input_filter

// The name filter above the list box. On After Edit is what narrows the list,
//   so it happens on every keystroke; On Data Change would not arrive until
//   the field was validated.

// 4D has not written the field back to Form.filter at that point, so the
//   in-progress text is read with Get edited text.

// The focus events gate the Return trap, so Return in the filter field does
//   not save and dismiss the dialog.

// Created by Wayne Stewart (Claude) on 2026-08-26
// ----------------------------------------------------

Case of

	: (Form event code=On After Edit)
		Form.filter:=Get edited text
		Fnd_Pref_EditorFilter

	: (Form event code=On Getting Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; False)

	: (Form event code=On Losing Focus)
		OBJECT SET ENABLED(*; "btn_trapReturn"; True)

End case
