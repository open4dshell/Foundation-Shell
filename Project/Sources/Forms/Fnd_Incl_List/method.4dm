// ----------------------------------------------------
// Form Method: Fnd_Incl_List

// The included list Fnd_Incl shows in a subform container on an input form. Its Form
//   is the list's state, which Fnd_Incl_Attach gives the container. Fnd_Incl_AttachIn
//   does the rest, in this subform.

// Created by Wayne Stewart (Claude) on 2026-11-30
// Wayne Stewart (Claude), 2026-12-21 - Lays the columns out once more when the window stops resizing
// ----------------------------------------------------

Case of
	: (Form event code=On Resize)
		Fnd_Incl_FillLastColumn(String(Form.list))
		SET TIMER(20)  // Restarted by every step of a resize, so it fires once the window is still

	: (Form event code=On Timer)
		SET TIMER(0)
		Fnd_Incl_FillLastColumn(String(Form.list))  // A settling pass, in case a step was missed

	: (Form=Null)
	: (Form.pending#Null)  // On Load, on a page Fnd_Incl_Attach could not reach
		Fnd_Incl_AttachPending(String(Form.list))
End case
