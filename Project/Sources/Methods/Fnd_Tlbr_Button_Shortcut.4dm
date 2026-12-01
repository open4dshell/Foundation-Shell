//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Shortcut (buttonName; shortcutKey)

// Associates a Command key shortcut with the button.

// Access: Private

// Parameters: 
//   $buttonName_t : Text : A button name
//   $shortcutKey_t : Text : The shortcut letter to assign

// Returns: nothing

// Created by Mark Mitchenall on 11/2/02
// Toolbar Component - © mitchenall.com 2002
// Modified by Dave Batton on Jan 6, 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonName_t : Text; $shortcutKey_t : Text)

var $buttonNumber : Integer

Fnd_Tlbr_Init

$buttonNumber:=Fnd_Tlbr_Object_GetNumber($buttonName_t)

If ($buttonNumber>0)
	Fnd.Tlbr.Shortcuts_c[$buttonNumber-1]:=$shortcutKey_t
	
Else 
	Fnd_Gen_BugAlert(Current method name; "Button name not found: "+$buttonName_t)
End if 