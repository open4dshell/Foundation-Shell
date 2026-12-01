//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_FormMethod

// Standard form method for non-modal forms. 
// Handles the close box and quitting the application.
//  Responds to
//    On Activate
//    On Close Box
//    On Outside Call 
//    Fnd_Gen_QuitNow
//    Fnd_Wnd_CloseAllWindows

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2003
// 2021-05-04 WBS - Remove Fnd_Gen_ComponentAvailable calls 
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $closeNow_b : Boolean

$closeNow_b:=Fnd_Wnd_CloseNow

Case of 
	: (($closeNow_b) | (Fnd_Gen_QuitNow))
		CANCEL
		
	: (Form event code=On Activate)
		Fnd_Gen_MenuBar
		
		
	: (Form event code=On Close Box)
		If (Macintosh option down)
			Fnd_Wnd_CloseAllWindows
		End if 
		CANCEL  // Close this window.
End case 
