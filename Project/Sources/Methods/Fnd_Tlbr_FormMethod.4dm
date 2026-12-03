//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_FormMethod

// To be called from any form method that inherits the toolbar form.
// Expects the On Load and On Resize form events to be enabled.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 15, 2004
//   Based on code by Mark Mitchenall.
// Modified by Dave Batton on May 15, 2004
//   Now the Fnd_Tlbr_Redraw method is called when the window is resized,
//   regardless of the toolbar style.
// Modified by Dave Batton on Mar 22, 2005
//   The toolbar background now gets redrawn on all resizes with 4D 2004.
// Modified by Dave Batton on May 10, 2005
//   Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
// Modified by Dave Batton on Nov 18, 2005
//   Added code to move the invisible "offscreen" buttons offscreen.
// Modified by Dave Batton on Feb 27, 2007
//   Now we call Fnd_Tlbr_StatusMessage to hide the status line in case it was previously set to blank.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-03 - Buttons are laid out again on every resize, whatever the style
// ----------------------------------------------------

var $objectNumber_i : Integer

Fnd_Tlbr_Init

Case of 
	: (Current process=1)
		// Don't do this stuff in the User process.
		
		
	: (Form event code=On Load)
		OBJECT SET VISIBLE(*; "Fnd_Tlbr_HideThis@"; False)  // Hide objects we never want to show at runtime.
		OBJECT SET VISIBLE(*; "Fnd_Tlbr_Info_@"; False)  // Hide the status bar background for the platform we're not using.
		
		// Move the offscreen buttons offscreen.
		OBJECT MOVE(*; "Fnd_Tlbr_OffscreenButton@"; 0; -100)
		
		Fnd.Tlbr.ButtonsAreValid_b:=False
		Fnd.Tlbr.BackgroundIsValid_b:=False
		
		Fnd_Tlbr_UpdateButtons
		Fnd_Tlbr_UpdateBackground
		Fnd_Tlbr_StatusMessage(Fnd.Tlbr.Status_t)  // DB070227 - Hides the objects if they're blank.
		
		
	: (Form event code=On Activate)
		// Enable the buttons we disabled.
		For ($objectNumber_i; 1; Fnd.Tlbr.UsedObjects_i)
			If (Fnd.Tlbr.Types_c[$objectNumber_i-1]=0)  // It's a button.
				If (Bool(Fnd.Tlbr.Enabled_c[$objectNumber_i-1]))
					//ENABLE BUTTON(Fnd_Tlbr_PictureButtons_aptr{$objectNumber_i}->)
					OBJECT SET ENABLED(*; "Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"; True)
				End if 
			End if 
		End for 
		
		
	: (Form event code=On Deactivate)
		// We disable all of the buttons when the window is not frontmost.
		For ($objectNumber_i; 1; Fnd.Tlbr.UsedObjects_i)
			If (Fnd.Tlbr.Types_c[$objectNumber_i-1]=0)  // It's a button.
				//DISABLE BUTTON(Fnd_Tlbr_PictureButtons_aptr{$objectNumber_i}->)
				OBJECT SET ENABLED(*; "Fnd_Tlbr_PictureButton"+String($objectNumber_i)+"_i"; False)
			End if 
		End for 
		
		
	: (Form event code=On Resize)
		// Every style, not just Small: 4D stretches a button that crosses the form's design
		//   width and pushes the ones beyond it right, so they must be put back each time.
		Fnd.Tlbr.ButtonsAreValid_b:=False
		Fnd_Tlbr_UpdateButtons
		
		If (Application version>="0800")  // DB050321 - Are we using 4D 2004?
			Fnd.Tlbr.BackgroundIsValid_b:=False
		End if 
		Fnd_Tlbr_UpdateBackground
End case 
