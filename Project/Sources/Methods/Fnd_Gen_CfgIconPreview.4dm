//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconPreview (icon)

// Draws the four previews of an icon of the icon converter's list, in the properties pRoundLight,
//   pRoundDark, pPlainLight and pPlainDark: the normal frame, the top one, of the @2x strip as the
//   modern toolbar will show it. A Round preview is 64 pixels square and a Plain one 48. The pictures
//   are drawn from the sizes the icon has, as Fnd_Tlbr_IconConvert does. An icon with no picture
//   leaves its previews as they were.

// Access: Private

// Parameters:
//   $icon_o : Object : An icon of the list (see Fnd_Gen_CfgIconGroup), changed in place

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($icon_o : Object)

var $kind_t; $normal_t; $pressed_t; $property_t : Text
var $cell_i; $pixels_i : Integer
var $dark_b : Boolean
var $kinds_c : Collection
var $kind_o; $pick_o : Object
var $strip_pic : Picture

If ($icon_o#Null)
	$kinds_c:=New collection({kind: "Round"; cell: 64; pixels: 36; light: "pRoundLight"; dark: "pRoundDark"}; {kind: "24"; cell: 48; pixels: 48; light: "pPlainLight"; dark: "pPlainDark"})
	
	For each ($kind_o; $kinds_c)
		$kind_t:=$kind_o.kind
		$cell_i:=$kind_o.cell
		$pixels_i:=$kind_o.pixels
		$pick_o:=Fnd_Tlbr_IconSource($icon_o.sizes; $pixels_i)
		
		If ($pick_o#Null)
			$normal_t:=Fnd_Tlbr_IconBase64($pick_o.normal)
			$pressed_t:=Fnd_Tlbr_IconBase64($pick_o.pressed)
			
			For each ($dark_b; New collection(False; True))
				$property_t:=Choose($dark_b; $kind_o.dark; $kind_o.light)
				$strip_pic:=Fnd_Tlbr_IconStrip($kind_t; 2; $dark_b; $normal_t; $pressed_t)
				
				If (Picture size($strip_pic)>0)
					TRANSFORM PICTURE($strip_pic; Crop; 0; 0; $cell_i; $cell_i)
					$icon_o[$property_t]:=$strip_pic
				End if 
			End for each 
		End if 
	End for each 
End if 
