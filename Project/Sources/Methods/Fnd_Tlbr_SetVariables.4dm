//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_SetVariables

// Updates the toolbar variables depending on the current platform and size settings.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jan 16, 2005
// Modified by Dave Batton on Apr 14, 2005
//   Added support for the new Prefs style toolbar.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for menu buttons.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Case of 
	: (((Fnd.Tlbr.Style_t="Large") | (Fnd.Tlbr.Style_t="Prefs")) & (Fnd.Tlbr.Platform_t="Win"))
		Fnd.Tlbr.ButtonLeftOffset_i:=1
		Fnd.Tlbr.ButtonTopOffset_i:=1
		Fnd.Tlbr.ButtonPadding_i:=0
		Fnd.Tlbr.DividerImageName_t:="Fnd_Tlbr_Divider_LargeWin"
		Fnd.Tlbr.DividerPadding_i:=1
		Fnd.Tlbr.DividerTopOffset_i:=2
		Fnd.Tlbr.MenuTopOffset_i:=35  // DB051118
		
		
	: ((Fnd.Tlbr.Style_t="Large") & (Fnd.Tlbr.Platform_t="Mac"))
		Fnd.Tlbr.ButtonLeftOffset_i:=12
		Fnd.Tlbr.ButtonTopOffset_i:=0
		Fnd.Tlbr.ButtonPadding_i:=12
		Fnd.Tlbr.DividerImageName_t:="Fnd_Tlbr_Divider_LargeMac"
		Fnd.Tlbr.DividerPadding_i:=12
		Fnd.Tlbr.DividerTopOffset_i:=3
		Fnd.Tlbr.MenuTopOffset_i:=40  // DB051118
		
		
	: ((Fnd.Tlbr.Style_t="Prefs") & (Fnd.Tlbr.Platform_t="Mac"))  // DB050413
		Fnd.Tlbr.ButtonLeftOffset_i:=7
		Fnd.Tlbr.ButtonTopOffset_i:=0
		Fnd.Tlbr.ButtonPadding_i:=2  // Since the padding's built into the button.
		If (Fnd.Tlbr.Platform_t="Win")
			Fnd.Tlbr.DividerImageName_t:="Fnd_Tlbr_Divider_LargeWin"
		Else 
			Fnd.Tlbr.DividerImageName_t:="Fnd_Tlbr_Divider_LargeMac"
		End if 
		Fnd.Tlbr.DividerPadding_i:=7
		Fnd.Tlbr.DividerTopOffset_i:=3
		Fnd.Tlbr.MenuTopOffset_i:=0  //  ` DB051118 - Not a valid option.
		
		
	: (Fnd.Tlbr.Style_t="Small@")
		Fnd.Tlbr.ButtonLeftOffset_i:=4
		Fnd.Tlbr.ButtonTopOffset_i:=4
		Fnd.Tlbr.ButtonPadding_i:=4  // The space between buttons.
		Fnd.Tlbr.DividerImageName_t:="Fnd_Tlbr_Divider_Small"+Substring(Fnd.Tlbr.Platform_t; 1; 3)
		Fnd.Tlbr.DividerPadding_i:=4
		Fnd.Tlbr.DividerTopOffset_i:=4
		Fnd.Tlbr.MenuTopOffset_i:=22  // DB051118
		
	Else 
		Fnd_Gen_BugAlert(Current method name; "Unrecognized toolbar style name: "+Fnd.Tlbr.Style_t)
End case 

Fnd.Tlbr.ButtonsAreValid_b:=False
