//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_Window_Update

// Rebuilds the Window menu from the Fnd_Wnd window registry: one item for each window
//   listed in it, then Close All Windows.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 21, 2003
// Modified by Dave Batton on Feb 5, 2004
//   We now test to make sure Count menu items is passed a valid value.
// Modified by Dave Batton on Dec 26, 2004
//   The "Close All Windows" menu item no longer disappears when more windows are open than the menu supports.
// Modified by Dave Batton on Mar 16, 2006
//   Changed the timeout value to use the new variable rather than being hard-coded.
// Modified by Dave Batton on Mar 26, 2007
//   Renamed this method to Fnd_Menu_Window_Update and changed it from Private to Protected.
//   It was previously named Fnd_Menu_UpdateWindowsMenu.
//   Changed all of the <>Fnd_Menu_WindowMenu_i IP variables to process variables.
//   Modified the test to make sure the Window menu exists before trying to use it.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $menuItem_i : Integer
var $windows_c : Collection
var $entry_o : Object

$windows_c:=Fnd_Wnd_Windows(New object("inMenu"; True))  // Purges first.

// First we delete any existing items from the menu.
For ($menuItem_i; Count menu items(String(Storage.Fnd.Menu.windowMenu)); 1; -1)
	DELETE MENU ITEM(String(Storage.Fnd.Menu.windowMenu); $menuItem_i)
End for 

// Add a menu item for each window.  The item parameter is the window reference.
For each ($entry_o; $windows_c)
	APPEND MENU ITEM(String(Storage.Fnd.Menu.windowMenu); $entry_o.title)
	SET MENU ITEM METHOD(String(Storage.Fnd.Menu.windowMenu); -1; "Fnd_Menu_WindowItem")
	SET MENU ITEM PARAMETER(String(Storage.Fnd.Menu.windowMenu); -1; String($entry_o.window))
End for each 

If ($windows_c.length>0)
	APPEND MENU ITEM(String(Storage.Fnd.Menu.windowMenu); "(-")
	APPEND MENU ITEM(String(Storage.Fnd.Menu.windowMenu); Fnd_Loc_GetString("Fnd_Menu"; "CloseAllWindows"))
	SET MENU ITEM METHOD(String(Storage.Fnd.Menu.windowMenu); -1; "Fnd_Menu_WindowItem")
	SET MENU ITEM PARAMETER(String(Storage.Fnd.Menu.windowMenu); -1; "closeAll")
End if 
