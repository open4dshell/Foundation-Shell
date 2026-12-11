//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsShow (part{; show}) --> Boolean

// Sets and gets whether users see the View Options palette, or its Toolbar Appearance
//   section. Both are shown unless hidden. Use the constants:
//   Fnd_Out_ViewOptionsPanel    the palette; hidden, its Select menu item is not added
//   Fnd_Out_ViewOptionsToolbar  the Toolbar Appearance section
// The settings apply to every process. Call it at startup, before the menu bar is built
//   (in Fnd_Hook_Shell_Startup, for example).

// Access: Shared

// Parameters:
//   $part_t : Text : The part
//   $show_b : Boolean : True to show it, False to hide it (optional)

// Returns:
//   $0 : Boolean : True if the part is shown

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($part_t : Text; $show_b : Boolean) : Boolean

var $key_t : Text
var $shown_b : Boolean

Fnd_Out_Init

$part_t:=Lowercase($part_t)

If (($part_t#"panel") & ($part_t#"toolbar"))
	Fnd_Gen_BugAlert(Current method name; "Unrecognised part: "+$part_t)
	
Else 
	$key_t:="hide"+Choose($part_t="panel"; "Panel"; "Toolbar")
	
	If (Count parameters>=2)
		Use (Storage.Fnd.Out)
			Storage.Fnd.Out[$key_t]:=Not($show_b)
		End use 
	End if 
	
	$shown_b:=Not(Bool(Storage.Fnd.Out[$key_t]))
End if 

return $shown_b
