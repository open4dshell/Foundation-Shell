//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PalettePrompt ($open_b : Boolean)

// Hides the View Options palette while a dialog is up over it (True), and shows
//   it again afterwards (False). Call it in the list's own process, once either side
//   of the dialog, with nothing between that can exit.

// Access: Private

// Parameters:
//   $open_b : Boolean : True as the dialog is about to open, False once it has closed

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

#DECLARE($open_b : Boolean)

Use (Storage.Fnd.Out)
	Storage.Fnd.Out.promptOpen:=$open_b
End use

If ($open_b)
	HIDE PROCESS(Storage.Fnd.Out.paletteProcess)
Else
	SHOW PROCESS(Storage.Fnd.Out.paletteProcess)
End if
