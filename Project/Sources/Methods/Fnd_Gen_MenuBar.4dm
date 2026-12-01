//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_MenuBar ({menu bar name})

// If the Menu component is installed, it is called to handle the menu bar.
// If it's not, nothing happens with the menus.

// Access: Shared

// Parameters: 
//   $inMenuBarName_t : Text : menu bar name (optional)

// Returns: Nothing

// Created by Dave Batton on Aug 16, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected parameter list in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inMenuBarName_t : Text)

Fnd_Gen_Init

If (Count parameters>=1)
	Use (Storage.Fnd.Gen)
		Storage.Fnd.Gen.menuName:=$inMenuBarName_t
	End use 
End if 

If (String(Storage.Fnd.Gen.menuName)#"")
	SET MENU BAR(String(Storage.Fnd.Gen.menuName))
	
Else 
	Fnd_Menu_MenuBar("*")
End if 