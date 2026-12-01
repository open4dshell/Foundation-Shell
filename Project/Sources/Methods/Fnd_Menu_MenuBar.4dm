//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_MenuBar ({"*"})

// Updates the menu bar.

// Access: Shared

// Parameters: 
//   $inForce_t : Text : Pass "*" to force a full update (optional)

// Returns: Nothing

// Created by Dave Batton on Aug 16, 2003
// Modified by Dave Batton on Feb 22, 2004
//   We're now calling the Foundation menu bar by its name rather than by its number.
// Modified by Dave Batton on May 22, 2004
//   We no longer load the menu bar and localize it each time this
//   method is called.  Instead, if the same menu bar name is passed
//   as last time, we just update the existing menu.
//   Added the optional "*" parameter to force a full update.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inForce_t : Text)

var $menuBarName_t; $formula_t : Text

Fnd_Menu_Init

If (Count parameters>=1)
	If ($inForce_t="*")
		Fnd.Menu.lastMenuBarName:=""  // Forces a full redraw.
	End if 
End if 

$menuBarName_t:=Fnd_Menu_MenuBarName
If ($menuBarName_t#String(Fnd.Menu.lastMenuBarName))
	SET MENU BAR(String(Storage.Fnd.Menu.menuBar))  //;Current process;*)
	If (Current process=Frontmost process(*))  // Only the frontmost process gets to mess with the menu bar.
		If ($menuBarName_t="Fnd_Menu")  // The default Foundation menu.
			SET MENU BAR(String(Storage.Fnd.Menu.menuBar))  //;Current process)
			Fnd_Menu_Window_Update
			If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Menu_UpdateMenuBar")=1)
				EXECUTE METHOD("Fnd_Hook_Menu_UpdateMenuBar"; *)
			End if 
		End if 
		Fnd.Menu.lastMenuBarName:=$menuBarName_t
	End if 
End if 

If ($menuBarName_t="Fnd_Menu")  // The default Foundation menu.
	If (Current process=Frontmost process(*))  // Only the frontmost process gets to mess with the menu bar.
		Fnd_Menu_EnableDisableItems  // Enable/disable items based on the frontmost window.
	End if 
End if 
