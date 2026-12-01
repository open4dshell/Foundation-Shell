//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_OnShortcut (shortcut key)

// Called from the On Clicked form event of all of the shortcut key buttons.

// Access: Shared

// Parameters: 
//   $shortcutKey_t : Text : The shortcut key code

// Returns: Nothing

// Created by Dave Batton on Feb 17, 2004
// Based on a routine from Mark Mitchenall's Toolbar Component.
// Modified by Dave Batton on May 10, 2005
//   Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
// Modified by: Walt Nelson (3/10/10) - Guy Algot fixed shortcuts after Dave Nasralla's fix for Windows user's
//   intermittent failure to resolve the "Self" pointer
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($shortcutKey_t : Text)

var $ButtonName_t; $keyName_t : Text
var $buttonNumber_i; $i : Integer
var $ButtonPointer_ptr : Pointer  // Stays nil: Fnd_Tlbr_Button_OnClicked works from the name

// Matched by key name, not indexOf: 4D text comparison finds Char(Backspace)="" True, so
//   indexOf took the first button with no shortcut. The name also lets a special key arrive
//   as its character (Char(Backspace)) and match one registered by name ("Backspace").
$keyName_t:=Fnd_Tlbr_ShortcutKeyName_Get($shortcutKey_t)
$buttonNumber_i:=0  // 1-based, as the object names; 0 when not found
For ($i; 1; Fnd.Tlbr.Shortcuts_c.length)
	If (($buttonNumber_i=0) && (Length(Fnd.Tlbr.Shortcuts_c[$i-1])>0))  // Length, not #"": Char(Backspace)#"" is False
		If (Fnd_Tlbr_ShortcutKeyName_Get(Fnd.Tlbr.Shortcuts_c[$i-1])=$keyName_t)
			$buttonNumber_i:=$i
		End if
	End if
End for

If ($buttonNumber_i>0)
	If (Bool(Fnd.Tlbr.Enabled_c[$buttonNumber_i-1]))
		$ButtonName_t:="Fnd_Tlbr_PictureButton"+String($buttonNumber_i)+"_i"
		Fnd_Tlbr_Button_OnClicked($ButtonPointer_ptr; $ButtonName_t)  // End of Modified by: Walt Nelson (3/10/10)
		
	End if 
End if 