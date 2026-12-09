//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Appearance (setting{; value}) --> Text

// Sets and gets how the modern toolbar form looks. The classic toolbar ignores it.
// The settings apply to every process, so call this once, at startup.
//   "Strip"    "Auto", "Lighter", "Darker" or "Clear"
//   "Buttons"  "Plain" or "Round"
//   "Colour"   "Single" or "Tinted"
// "Auto" is darker than the window in light mode and lighter in dark mode.
// The small toolbar styles always have plain buttons.

// Access: Shared

// Parameters:
//   $setting_t : Text : The setting
//   $value_t : Text : The new value (optional)

// Returns:
//   $0 : Text : The setting's value

// Created by Wayne Stewart (Claude) (2026-12-09)
// ----------------------------------------------------

#DECLARE($setting_t : Text; $value_t : Text) : Text

var $choices_o : Object
var $index_i : Integer
var $current_t : Text

Fnd_Tlbr_Init

$setting_t:=Lowercase($setting_t)  // Object keys are case-sensitive
$choices_o:=New object
$choices_o.strip:=New collection("Auto"; "Lighter"; "Darker"; "Clear")
$choices_o.buttons:=New collection("Plain"; "Round")
$choices_o.colour:=New collection("Single"; "Tinted")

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
End if 

return $current_t
