//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_DisableAllMenuItems (menu reference)

// Disables all menu items in the specified menu.
// A temporary work-around for a 4D v11 SQL 1.0 bug, which doesn't
//   disable all menu items if 0 is passed as the menu item.

// Access: Private

// Parameters: 
//   $menu_t : String : A menu reference

// Returns: Nothing

// Created by Dave Batton on Oct 24, 2007
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($menu_t : Text)

var $item_i : Integer


For ($item_i; 1; Count menu items($menu_t))
	DISABLE MENU ITEM($menu_t; $item_i)
End for 