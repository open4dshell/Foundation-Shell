//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Position ({position setting}) --> Number
// Project Method: Fnd_Wnd_Position (left; top; right; bottom) --> Number

// Allows the developer to get and set the window position for the upcoming window.
//   1 = Fnd_Wnd_CenterOnScreen = Centered on screen
//   2 = Fnd_Wnd_CenterOnWindow = Centered over frontmost window
//   3 = Fnd_Wnd_MacOSXSheet = Sheet if possible, or centered over frontmost window
//   4 = Fnd_Wnd_Stack = Stacked with other stacked windows
//   5 = Fnd_Wnd_StackOnWindow = Stacked over the frontmost window

// Optionally exact window coordinates can be passed.

// This method replaces the original Fnd_Wnd_SetPosition method, which is now obsolete.

// Access: Shared

// Parameters: 
//   $left_i : Longint : Window position (optional)
//   $top_i : Longint : Relative to Window (optional)

// Parameters: 
//   $left_i : Longint : Left
//   $top_i : Longint : Top 
//   $Right_i : Longint : Right
//   $Bottom_i : Longint : Bottom

// Returns: 
//   $0 : Longint : Current window position setting

// Created by Dave Batton on Apr 23, 2005
// Modified by Dave Batton on Mar 1, 2006
//   Added a new option that allows you to pass all four coordinates to this routine.
// Mod by Wayne Stewart, 2022-04-25 - Allow Relative to parameter
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($left_i : Integer; $top_i : Integer; $Right_i : Integer; $Bottom_i : Integer) : Integer

Fnd_Wnd_Init

Case of 
	: (Count parameters=1)
		Fnd.Wnd.WindowPosition_i:=$left_i
		
	: (Count parameters=2)
		Fnd.Wnd.WindowPosition_i:=$left_i
		Fnd.Wnd.RelativeTo_i:=$top_i
		
	: (Count parameters=4)
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_Exact  // New Fnd_Wnd_Exact constant.
		Fnd.Wnd.Left_i:=$left_i
		Fnd.Wnd.Top_i:=$top_i
		Fnd.Wnd.Right_i:=$Right_i
		Fnd.Wnd.Bottom_i:=$Bottom_i
		
End case 

Case of   // Translate the 4D positioning system to the Foundation positioning system
	: (Fnd.Wnd.WindowPosition_i=(On the left+At the top))
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_OnTheLeft+Fnd_Wnd_AtTheTop
		
	: (Fnd.Wnd.WindowPosition_i=(At the top))
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_AtTheTop
		
	: (Fnd.Wnd.WindowPosition_i=(On the right+At the top))  // This is ambiguous with 'On the left+At the bottom' 
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_OnTheRight+Fnd_Wnd_AtTheTop  // Assume top right and let developer know they should be using the 4D constants
		Fnd_Gen_BugAlert("Fnd_Wnd_Position"; "The 4D constants 'On the right+At the top' or 'On the left+At the bottom' were passed to the Fnd_Wnd_Position method, please use Fnd_Wnd constants instead.")
		
	: (Fnd.Wnd.WindowPosition_i=(On the right))
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_OnTheRight
		
	: (Fnd.Wnd.WindowPosition_i=(On the left))
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_OnTheLeft
		
	: (Fnd.Wnd.WindowPosition_i=(At the bottom))
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_AtTheBottom
		
	: (Fnd.Wnd.WindowPosition_i=(At the bottom+On the right))
		Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_AtTheBottom+Fnd_Wnd_OnTheRight
		
	Else 
		
		//: (Fnd.Wnd.WindowPosition_i=())
		//Fnd.Wnd.WindowPosition_i:=Fnd_Wnd_OnTheLeft+Fnd_Wnd_AtTheTop
		
		
End case 

return Fnd.Wnd.WindowPosition_i