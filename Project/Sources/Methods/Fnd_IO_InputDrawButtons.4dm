//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputDrawButtons

// Called from Fnd_IO_InputFormMethod when the window is first
//   open to draw the buttons from the inherited form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 20, 2004
// Modified by Dave Batton on Jan 6, 2005
//   Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b.
// Modified: [3] John Craig, 02/07/2014, 14:09:00 Changed the button height to match standard user interface guidelines
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $bttnLeft_i; $bttnTop_i; $bttnRight_i; $bttnBottom_i; $width_i : Integer

// First, see if the form was inherited. If not, we don't need to do anything.
OBJECT GET COORDINATES(*; "Fnd_IO_OKButton_i"; $bttnLeft_i; $bttnTop_i; $bttnRight_i; $bttnBottom_i)

$width_i:=$bttnRight_i-$bttnLeft_i
If (($width_i>0) & ($width_i<60))  // Don't do this if the form wasn't inherited or we've already modified them.
	// Localize the OK and Cancel buttons.
	// First we have to give them a new minumim size, since they're way too small.
	
	// Modified: [3] John Craig, 02/07/2014, 14:09:00 Changed the button height to match standard user interface guidelines -->
	//OBJECT MOVE(*;"Fnd_IO_OKButton_i";0;0;69;20;*)
	//OBJECT MOVE(*;"Fnd_IO_CancelButton_i";0;0;69;20;*)
	OBJECT MOVE(*; "Fnd_IO_OKButton_i"; 0; 0; 69; 22; *)
	OBJECT MOVE(*; "Fnd_IO_CancelButton_i"; 0; 0; 69; 22; *)
	// Modified: [3] John Craig, 02/07/2014, 14:09:00 Changed the button height to match standard user interface guidelines <--
	
	Fnd_Gen_ButtonText("Fnd_IO_OKButton_i"; Fnd_Loc_GetString("Fnd_IO"; "SaveButton"); Align right)
	Fnd_Gen_ButtonText("Fnd_IO_CancelButton_i"; Fnd_Loc_GetString("Fnd_IO"; "CancelButton"); Align right)
	
	// Move the invisible buttons offscreen. These buttons trap
	//   the Esc key and Command-W.
	OBJECT MOVE(*; "Fnd_IO_OffscreenButton@"; -2; -2; -1; -1; *)
	
	If (Not(Bool(Fnd.IO.DisplayNavButtons_b)))  // DB040909, DB050106
		// Hide the navigation buttons if we're not using them.
		OBJECT SET VISIBLE(*; "Fnd_IO_FirstButton_i"; False)
		OBJECT SET VISIBLE(*; "Fnd_IO_PrevButton_i"; False)
		OBJECT SET VISIBLE(*; "Fnd_IO_NextButton_i"; False)
		OBJECT SET VISIBLE(*; "Fnd_IO_LastButton_i"; False)
	End if 
End if 