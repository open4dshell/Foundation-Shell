//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Appearance (setting{; value}) --> Text

// Sets and gets how the modern toolbar form looks. The classic toolbar ignores it.
// The settings apply to every process, so call this once, at startup.
// Use the constants rather than the strings:
//   Fnd_Tlbr_Background  Fnd_Tlbr_BackgroundAuto, Fnd_Tlbr_BackgroundLighter,
//                        Fnd_Tlbr_BackgroundDarker or Fnd_Tlbr_BackgroundClear
//   Fnd_Tlbr_Buttons     Fnd_Tlbr_ButtonsPlain or Fnd_Tlbr_ButtonsRound
//   Fnd_Tlbr_Colour      Fnd_Tlbr_ColourSingle or Fnd_Tlbr_ColourTinted
//                        (Fnd_Tlbr_Color is the same setting)
//   Fnd_Tlbr_Icons       Fnd_Tlbr_IconsLucide, Fnd_Tlbr_IconsPhosphor or Fnd_Tlbr_IconsClassic
// The background is the band behind the buttons. Auto makes it darker than the
//   window in light mode and lighter in dark mode.
// The small toolbar styles always have plain buttons.
// A choice the user makes in View Options is saved for that user and returned instead.
// The icon set is Lucide unless set otherwise; a button can name its own when it is added.
//   A set is sharpest, and follows dark mode, once it is installed in the host (the
//   installer offers them; Fnd_Dev_ToolbarIcons copies one later). Classic has one colouring.

// Access: Shared

// Parameters:
//   $setting_t : Text : The setting
//   $value_t : Text : The new value (optional)

// Returns:
//   $0 : Text : The setting's value

// Created by Wayne Stewart (Claude) (2026-12-09)
// Wayne Stewart (Claude), 2026-12-10 - the Strip setting is now Background; constants
// Wayne Stewart (Claude), 2026-12-11 - Icons setting: Lucide, Phosphor or Classic
// Wayne Stewart (Claude), 2026-12-12 - the user's own choice, from View Options, wins
// ----------------------------------------------------

#DECLARE($setting_t : Text; $value_t : Text) : Text

var $choices_o : Object
var $index_i : Integer
var $current_t; $user_t : Text

Fnd_Tlbr_Init

$setting_t:=Lowercase($setting_t)  // Object keys are case-sensitive
$choices_o:=New object
$choices_o.background:=New collection("Auto"; "Lighter"; "Darker"; "Clear")
$choices_o.buttons:=New collection("Plain"; "Round")
$choices_o.colour:=New collection("Single"; "Tinted")
$choices_o.icons:=New collection("Lucide"; "Phosphor"; "Classic")

If ($choices_o[$setting_t]=Null)
	Fnd_Gen_BugAlert(Current method name; "Unrecognised setting: "+$setting_t)
	
Else 
	If (Count parameters>=2)
		$index_i:=$choices_o[$setting_t].indexOf($value_t)
		
		If ($index_i<0)
			Fnd_Gen_BugAlert(Current method name; "Invalid value for "+$setting_t+": "+$value_t)
			
		Else 
			Use (Storage.Fnd.Tlbr)
				Storage.Fnd.Tlbr[$setting_t]:=$choices_o[$setting_t][$index_i]  // Our spelling: it is part of a file or object name
			End use 
			Fnd.Tlbr.ButtonsAreValid_b:=False
			Fnd.Tlbr.BackgroundIsValid_b:=False
		End if 
	End if 
	
	$current_t:=String(Storage.Fnd.Tlbr[$setting_t])
	$user_t:=Fnd_Tlbr_UserAppearance($setting_t)
	If ($choices_o[$setting_t].indexOf($user_t)>=0)  // Ignored if it is no longer a choice
		$current_t:=$user_t
	End if 
End if 

return $current_t
