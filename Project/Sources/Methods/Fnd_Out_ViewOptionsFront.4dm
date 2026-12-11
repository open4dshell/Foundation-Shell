//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsFront ()

// Called from Fnd_Menu_EnableDisableItems, which runs on every Foundation
//   window's On Activate - keeps the Select > View Options... menu item and
//   the View Options palette's own visibility in step with which window is
//   front: enabled and fronted for an active Fnd_Out output window, disabled
//   and hidden for anything else (an input form, a non-Fnd_Out window).

// If the palette is open and a different list window has just come front,
//   publishes that list's candidates and state to the palette
//   (Fnd_Out_ViewOptionsPublish) so it retargets.

// Guards every Storage.Fnd.Out.paletteWindow/paletteProcess action with
//   Current process # Storage.Fnd.Out.paletteProcess: this method also runs
//   in the palette's own process (its form method tails into
//   Fnd_Gen_FormMethod, which calls Fnd_Gen_MenuBar on its own On Activate),
//   where Fnd_Gen_CurrentFormType is never Fnd_Gen_OutputForm - without the
//   guard the palette would hide itself the moment it was clicked.

// Hiding is Fnd_Out_PaletteShouldHide's decision, so a list that is closing,
//   or one of several, never hides the palette.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// Wayne Stewart (Claude), 2026-12-12 - the View Options item may be absent
// ----------------------------------------------------

var $frontChanged_b : Boolean

Fnd_Out_Init

If ((Fnd_Gen_CurrentFormType=Fnd_Gen_OutputForm) && (Fnd_Out_Active))

	If (Num(Storage.Fnd.Menu.items.selectViewOptions)>0)  // Not there when the palette is hidden
		ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectViewOptions))
	End if 
	ENABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectFitColumns))

	$frontChanged_b:=False

	If (Fnd.out.windowReference#Storage.Fnd.Out.frontWindow)

		Use (Storage.Fnd.Out)
			Storage.Fnd.Out.frontWindow:=Fnd.out.windowReference
			Storage.Fnd.Out.frontTable:=Fnd_VS_TableName(Fnd_Gen_CurrentTable)
		End use

		$frontChanged_b:=True

	End if

	If (Fnd_Out_PaletteIsOpen) && (Current process#Storage.Fnd.Out.paletteProcess)

		If (Not(Storage.Fnd.Out.promptOpen))  // A dialog over the list activates its own window, not an output form's: do not bring the palette back over it
			SHOW PROCESS(Storage.Fnd.Out.paletteProcess)
			Fnd_Wnd_BringToFront(Storage.Fnd.Out.paletteWindow)
		End if

		If ($frontChanged_b)
			Fnd_Out_ViewOptionsPublish
		End if

	End if

Else

	If (Num(Storage.Fnd.Menu.items.selectViewOptions)>0)  // Not there when the palette is hidden
		DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectViewOptions))
	End if 
	DISABLE MENU ITEM(String(Storage.Fnd.Menu.selectMenu); Num(Storage.Fnd.Menu.items.selectFitColumns))

	// Own window front with no output form: Fnd_IO_MultiWindow(False) shows the
	//   record in the list's own window, so the palette has nothing to serve.
	If (Fnd_Out_PaletteIsOpen) && (Current process#Storage.Fnd.Out.paletteProcess) && ((Fnd_Out_PaletteShouldHide(Frontmost window; Num(Fnd.out.windowReference))) || (Frontmost window=Num(Fnd.out.windowReference)))
		HIDE PROCESS(Storage.Fnd.Out.paletteProcess)
	End if

End if
