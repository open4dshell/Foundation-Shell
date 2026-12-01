//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_SetClickToCopy (enable?)

// Turns click-to-copy on or off for the alert, confirm and request dialogs.
//   While it is on, a click on the dialog's text puts that text on the
//   pasteboard: the heading, a blank line, then the details.
// It is off until this is called, and the setting is shared by every process,
//   so one call at startup is enough.

// Access: Shared

// Parameters:
//   $enable_b : Boolean : True to turn click-to-copy on, False to turn it off

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10 (FND-95)
// ----------------------------------------------------

#DECLARE($enable_b : Boolean)

Fnd_Dlg_Init

Use (Storage.Fnd.Dlg)
	Storage.Fnd.Dlg.ClickToCopy_b:=$enable_b
End use
