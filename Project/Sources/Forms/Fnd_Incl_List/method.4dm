// ----------------------------------------------------
// Form Method: Fnd_Incl_List

// The included list Fnd_Incl shows in a subform container on an input form. Its Form
//   is the list's state, which Fnd_Incl_Attach gives the container. Fnd_Incl_AttachIn
//   does the rest, in this subform.

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

Case of
	: (Form event code=On Resize)
		Fnd_Incl_FillLastColumn(String(Form.list))

	: (Form=Null)
	: (Form.pending#Null)  // On Load, on a page Fnd_Incl_Attach could not reach
		Fnd_Incl_AttachPending(String(Form.list))
End case
