//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_Display

// Displays the navigation palette.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 5, 2003
// Modified by Dave Batton on Feb 5, 2004
//   We now clear the arrays that held the setup info as soon as the palette is closed.
//   The window is no longer opened larger than the number of available buttons.
// Modified by Dave Batton on May 22, 2004
//   I was using 4D's "Palette window" constant in an EXECUTE statement, but that
//      didn't work with non-English versions of 4D. Now "1984" is used instead.
//   Changed the maximum number of buttons from 20 to 40.
// Modified by Dave Batton on Nov 9, 2004
//   Modified the preference name slightly. Didn't release an update just for this.
// Modified by Dave Batton on Jan 3, 2005
//   Now uses the window reference returned by the 'Open window' function instead
//      of using the 'Frontmost window' function.
// Modified by Dave Batton on Dec 14, 2005
//   Made an adjustment to account for the lack of Fnd_Wnd_MoveOnScreen getting called with multiple monitors.
// Modified by Dave Batton on Feb 26, 2006
//   Changed the error handler from Fnd_Gen_DummyMethod to Fnd_Wnd_DummyMethod.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $left_i; $top_i; $right_i; $bottom_i; $windowWidth_i; $windowRef_i : Integer

Fnd_Nav_Init

// If the developer hasn't specified anything for the palette, do it automatically now.
// The buttons must be in place before we launch the new process.
If (Storage.Fnd.Nav.buttons.length=0)
	Fnd_Nav_AutoConfigure
End if 

If (Fnd_Gen_LaunchAsNewProcess("Fnd_Nav_Display"; Storage.Fnd.Nav.ProcessName))
	If (Storage.Fnd.Nav.buttons.length>0)
		$left_i:=0
		$top_i:=0
		
		Fnd_Pref_GetWindow("Fnd_Nav: Navigation Palette Window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
		
		$windowWidth_i:=Fnd_Nav_WindowWidth
		
		// If no prefs exist for the palette position, use this default.
		Case of 
			: ($top_i#0)
				// We got what appears to be a valid preference value.
			: (Is Windows)
				$left_i:=Screen width-$windowWidth_i-4
				$top_i:=Menu bar height+20  // The constant value is to account for the window's title bar.
			Else   // Mac OS 9 or X.
				$left_i:=Screen width-$windowWidth_i
				$top_i:=Menu bar height+12  // The constant value is to account for the window's title bar.
		End case 
		
		$right_i:=$left_i+$windowWidth_i
		$bottom_i:=$top_i+Fnd_Nav_WindowHeight
		
		Fnd_Wnd_MoveOnScreen(->$left_i; ->$top_i; ->$right_i; ->$bottom_i; Palette window)
		
		Fnd_Gen_MenuBar  // Disables the Navigation Palette menu item.
		
		
		$windowRef_i:=Open window($left_i; $top_i; $right_i; $bottom_i; -Palette window; ""; "Fnd_Gen_SilentError")  // DB060226
		
		Use (Storage.Fnd.Nav)
			Storage.Fnd.Nav.WindowReference:=$windowRef_i
		End use 
		
		DIALOG("Fnd_Nav_Palette"; Fnd.Nav)  // Form.label1 … Form.label40 are the button texts.
		
		Fnd_Pref_SetWindow("Fnd_Nav: Navigation Palette Window"; $windowRef_i)
		
		CLOSE WINDOW
		
		Use (Storage.Fnd.Nav)
			Storage.Fnd.Nav.WindowReference:=-1
		End use 
		
	End if 
	
	// Clear the buttons so we start fresh the next time the palette is displayed.
	Use (Storage.Fnd.Nav)
		Storage.Fnd.Nav.buttons.clear()
	End use 
End if 
