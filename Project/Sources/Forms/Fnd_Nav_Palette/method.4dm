// ----------------------------------------------------
// Form Method: Fnd_Nav_Palette

// Created by Dave Batton on Sep 8, 2003
// Modified by Dave Batton on Jul 1, 2004
//   Added the On Outside Call test to check for updates.
//   Added support for colors.
// Mod by Wayne Stewart, (2021-04-05) - Added the resizing code to the On Load as well
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of
	: (Form event code=On Load)
		Fnd_Nav_UpdateColors
		CALL FORM(Storage.Fnd.Nav.WindowReference; "Fnd_Nav_Redraw")  // Force a redraw after opening window

	: (Form event code=On Close Box)
		CANCEL

	: (Fnd_Gen_QuitNow)
		CANCEL

	: (Form event code=On Outside Call)
		// Give a chance for any other palette commands to get called.
		DELAY PROCESS(Current process; 20)

		If (Bool(Storage.Fnd.Nav.needsRedraw))
			Use (Storage.Fnd.Nav)
				Storage.Fnd.Nav.needsRedraw:=False  // Cleared first: a button added during the redraw posts another call.
			End use
			Fnd_Nav_Redraw  // Resizes the window, or closes it when there are no buttons left.
			Fnd_Nav_UpdateColors
		End if
End case
