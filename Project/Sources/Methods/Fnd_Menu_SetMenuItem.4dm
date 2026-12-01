//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_SetMenuItem (menu number; item number; label)

// A wrapper for the SET MENU ITEM command that parses out the shortcut command
//   and sets it using 4D's SET MENU ITEM KEY command.
// Pass the shortcut at the end of the label after the "/" character.
//   Fnd_Menu_SetMenuItem (1;5;"Print.../P")

// Access: Private

// Parameters: 
//   $menuNumber_i : Longint : The menu number
//   $itemNumber_i : Longint : The menu item number
//   $inLabel_t : Longint : The new label, with shortcut if desired

// Returns: Nothing

// Created by Dave Batton on Sep 29, 2003
// Modified by Dave Batton on May 22, 2004
//   Now tests to make sure the menu number > 0.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($menuNumber_i : Integer; $itemNumber_i : Integer; $inLabel_t : Text)

var $shortcut_i; $position_i : Integer
var $label_t : Text

$label_t:=$inLabel_t

If ($menuNumber_i>0)  // DB040522 - New test
	$position_i:=Position("/"; $label_t)
	If ($position_i>0)
		$shortcut_i:=Character code(Substring($label_t; $position_i+1; 1))
		$label_t:=Substring($label_t; 1; $position_i-1)
	Else 
		$shortcut_i:=0
	End if 
	
	SET MENU ITEM($menuNumber_i; $itemNumber_i; $label_t)
	
	If ($itemNumber_i>0)  // Since we may have passed a menu title.
		SET MENU ITEM SHORTCUT($menuNumber_i; $itemNumber_i; $shortcut_i)
	End if 
End if 