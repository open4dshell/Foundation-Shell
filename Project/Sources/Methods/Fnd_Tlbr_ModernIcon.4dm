//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_ModernIcon (object number) --> Text

// Returns the icon of a modern toolbar button, as OBJECT SET FORMAT wants it, or an
//   empty string if the button has no icon.
// Modern icons are four-frame pictures. A Foundation icon comes from the button's own icon
//   set, or else the one Fnd_Tlbr_Appearance sets, and the first of these is used:
//   the host's own picture in its alternative picture folder (Fnd_Bttn_AlternativePicturePath),
//     when that folder is inside the host's Resources folder
//   the host's copy of the icon set, in Resources/Foundation/Toolbar/<set>/<colour>/
//     (Classic, with one colouring, has no colour folder)
//   Foundation's own copy of the set, which cannot change with dark mode while the form is open
//   the classic picture, as the classic toolbar draws it
// The developer's own icon comes from the host's Resources/Foundation/Toolbar folder, or
//   is drawn as the classic toolbar draws it. Round_<name>.png is used for
//   Round buttons and 16_<name>.png for the Small styles, when there is one, else <name>.png.
//   Fnd_Dev_ToolbarIconsConvert makes all three from the host's classic pictures.

// Access: Private

// Parameters:
//   $objectNumber_i : Integer : The button's object number

// Returns:
//   $icon_t : Text : The picture part of the display format

// Created by Wayne Stewart (Claude) (2026-12-09)
// Wayne Stewart (Claude), 2026-12-11 - icon sets, per button too; the alternative picture folder first
// Wayne Stewart (Claude), 2026-12-12 - a host's own icon in Round and Small versions
// ----------------------------------------------------

#DECLARE($objectNumber_i : Integer)->$icon_t : Text

var $name_t; $size_t; $file_t; $setName_t; $set_t; $alt_t; $resources_t; $variant_t : Text
var $normal_pic; $clicked_pic; $disabled_pic; $frames_pic : Picture
var $source_f : 4D.File

$name_t:=String(Fnd.Tlbr.IconNames_c[$objectNumber_i-1])

If ($name_t#"")
	$size_t:=Choose(Fnd.Tlbr.Style_t="Small@"; "16_"; "24_")
	
	If ($name_t="Fnd_Bttn_@")  // One of ours, perhaps with a size in its name already
		$name_t:=Substring($name_t; Length("Fnd_Bttn_")+1)
		If (($name_t="16_@") | ($name_t="24_@") | ($name_t="32_@"))
			$name_t:=Substring($name_t; 4)
		End if 
		
		If ((Fnd_Tlbr_Appearance(Fnd_Tlbr_Buttons)="Round") & ($size_t="24_"))
			$file_t:="Fnd_Bttn_Round_"+$name_t+".png"
		Else 
			$file_t:="Fnd_Bttn_"+$size_t+$name_t+".png"
		End if 
		$setName_t:=String(Fnd.Tlbr.IconSets_c[$objectNumber_i-1])
		If ($setName_t="")
			$setName_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Icons)
		End if 
		$set_t:="Foundation/Toolbar/"+$setName_t+"/"
		If ($setName_t#"Classic")  // Classic has one colouring
			$set_t:=$set_t+Fnd_Tlbr_Appearance(Fnd_Tlbr_Colour)+"/"
		End if 
		$name_t:="Fnd_Bttn_"+$size_t+$name_t  // The classic picture's name
		
		// A file: path is relative to the host's Resources folder, so an alternative folder elsewhere is not used
		$alt_t:=Fnd_Bttn_AlternativePicturePath
		$resources_t:=Get 4D folder(Current resources folder; *)
		If (($alt_t#"") & (Position($resources_t; $alt_t)=1))
			If (File($alt_t+$file_t; fk platform path).exists)
				$icon_t:="file:"+Replace string(Substring($alt_t; Length($resources_t)+1); Folder separator; "/")+$file_t
			End if 
		End if 
		
		If ($icon_t="")
			If (File("/RESOURCES/"+$set_t+$file_t; *).exists)
				$icon_t:="file:"+$set_t+$file_t  // By path, so 4D finds the @2x and _dark files itself
			End if 
		End if 
		
		If ($icon_t="")  // Foundation's copy is out of reach of a file: path, so it is loaded at double resolution
			$variant_t:=Replace string($file_t; ".png"; "@2x"+Choose(FORM Get color scheme="dark"; "_dark"; "")+".png")
			$source_f:=File("/RESOURCES/"+$set_t+$variant_t)
			If ($source_f.exists)
				BLOB TO PICTURE($source_f.getContent(); $frames_pic; ".png")
			End if 
		End if 
		
	Else   // The developer's own
		// Round and Small versions first, then the plain one
		If ((Fnd_Tlbr_Appearance(Fnd_Tlbr_Buttons)="Round") & ($size_t="24_"))
			$file_t:="Foundation/Toolbar/Round_"+$name_t+".png"
		Else 
			If ($size_t="16_")
				$file_t:="Foundation/Toolbar/16_"+$name_t+".png"
			Else 
				$file_t:=""
			End if 
		End if 
		If ($file_t#"")
			If (Not(File("/RESOURCES/"+$file_t; *).exists))
				$file_t:=""
			End if 
		End if 
		If ($file_t="")
			$file_t:="Foundation/Toolbar/"+$name_t+".png"
			If (Not(File("/RESOURCES/"+$file_t; *).exists))
				$file_t:=""
			End if 
		End if 
		If ($file_t#"")
			$icon_t:="file:"+$file_t
		End if 
	End if 
	
	If (($icon_t="") & (Picture size($frames_pic)=0))
		$normal_pic:=Fnd_Bttn_GetIcon($name_t)
		If (Picture size($normal_pic)>0)
			$clicked_pic:=Fnd_Bttn_GetIcon($name_t; "selected")
			$disabled_pic:=Fnd_Bttn_GetIcon($name_t; "disabled")
			$frames_pic:=$normal_pic/$clicked_pic/$normal_pic/$disabled_pic  // Normal, clicked, rollover, disabled
		End if 
	End if 
	
	If (($icon_t="") & (Picture size($frames_pic)>0))
		EXECUTE METHOD("Fnd_Host_Tlbr_SetBtnPict"; *; $objectNumber_i; $frames_pic)
		$icon_t:="Fnd_Tlbr_ButtonImage"+String($objectNumber_i)+"_pic"
	End if 
End if 
