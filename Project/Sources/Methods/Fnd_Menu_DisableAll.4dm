//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_DisableAll

// Disables all of the menu items.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on May 19, 2005
// ----------------------------------------------------

var $menu_i; $menuItem_i : Integer

For ($menu_i; 1; Count menus)
	For ($menuItem_i; 1; Count menu items($menu_i))
		DISABLE MENU ITEM($menu_i; $menuItem_i)
	End for 
End for 
