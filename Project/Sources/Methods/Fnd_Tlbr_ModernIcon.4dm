//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_ModernIcon (object number) --> Text

// Returns the icon of a modern toolbar button, as OBJECT SET FORMAT wants it, or an
//   empty string if the button has no icon.
// Modern icons are four-frame pictures in the host's Resources/Foundation/Toolbar
//   folder. An icon with no picture there is shown as the classic toolbar draws it.

// Access: Private

// Parameters:
//   $objectNumber_i : Integer : The button's object number

// Returns:
//   $icon_t : Text : The picture part of the display format

// Created by Wayne Stewart (Claude) (2026-12-09)
// ----------------------------------------------------

#DECLARE($objectNumber_i : Integer)->$icon_t : Text

var $name_t; $path_t; $size_t : Text
var $normal_pic; $clicked_pic; $disabled_pic; $frames_pic : Picture

$name_t:=String(Fnd.Tlbr.IconNames_c[$objectNumber_i-1])

If ($name_t#"")
	$size_t:=Choose(Fnd.Tlbr.Style_t="Small@"; "16_"; "24_")
	
	If ($name_t="Fnd_Bttn_@")  // One of ours, perhaps with a size in its name already
		$name_t:=Substring($name_t; Length("Fnd_Bttn_")+1)
		If (($name_t="16_@") | ($name_t="24_@") | ($name_t="32_@"))
			$name_t:=Substring($name_t; 4)
		End if 
		
		$path_t:="Foundation/Toolbar/"+Fnd_Tlbr_Appearance("Colour")+"/Fnd_Bttn_"
		If ((Fnd_Tlbr_Appearance("Buttons")="Round") & ($size_t="24_"))
			$path_t:=$path_t+"Round_"+$name_t+".png"
		Else 
			$path_t:=$path_t+$size_t+$name_t+".png"
		End if 
		$name_t:="Fnd_Bttn_"+$size_t+$name_t
		
	Else   // The developer's own
		$path_t:="Foundation/Toolbar/"+$name_t+".png"
	End if 
	
	If (File("/RESOURCES/"+$path_t; *).exists)
		$icon_t:="file:"+$path_t  // By path, so 4D finds the @2x and _dark files itself
		
	Else 
		$normal_pic:=Fnd_Bttn_GetIcon($name_t)
		If (Picture size($normal_pic)>0)
			$clicked_pic:=Fnd_Bttn_GetIcon($name_t; "selected")
			$disabled_pic:=Fnd_Bttn_GetIcon($name_t; "disabled")
			$frames_pic:=$normal_pic/$clicked_pic/$normal_pic/$disabled_pic  // Normal, clicked, rollover, disabled
			EXECUTE METHOD("Fnd_Host_Tlbr_SetBtnPict"; *; $objectNumber_i; $frames_pic)
			$icon_t:="Fnd_Tlbr_ButtonImage"+String($objectNumber_i)+"_pic"
		End if 
	End if 
End if 
