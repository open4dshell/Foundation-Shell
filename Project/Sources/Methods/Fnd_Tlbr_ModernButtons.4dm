//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_ModernButtons

// Lays out the native buttons and dividers of the modern toolbar form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-12-09)
// Wayne Stewart (Claude), 2026-12-10 - Custom button style, so Windows draws no hover box; minimum width 40
// ----------------------------------------------------

var $i; $left_i; $textWidth_i; $textHeight_i; $total_i; $available_i : Integer
var $windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i : Integer
var $top_i; $height_i; $gap_i; $dividerGap_i; $dividerTop_i; $dividerHeight_i : Integer
var $small_b; $menu_b : Boolean
var $name_t; $icon_t : Text
var $item_o : Object
var $items_c : Collection

Fnd.Tlbr.ButtonsAreValid_b:=True

OBJECT SET VISIBLE(*; "Fnd_Tlbr_PictureButton@"; False)
OBJECT SET VISIBLE(*; "Fnd_Tlbr_InvisibleButton@"; False)
OBJECT SET VISIBLE(*; "Fnd_Tlbr_Divider@"; False)
OBJECT SET VISIBLE(*; "Fnd_Tlbr_PrefHighlight"; False)
OBJECT SET ENABLED(*; "Fnd_Tlbr_Shortcut_@"; False)
OBJECT MOVE(*; "Fnd_Tlbr_Shortcut_@"; -1; -1; -1; -1; *)

$small_b:=(Fnd.Tlbr.Style_t="Small@")
If ($small_b)
	$left_i:=4
	$top_i:=3
	$height_i:=24
	$gap_i:=2
	$dividerGap_i:=6
	$dividerTop_i:=6
	$dividerHeight_i:=18
Else 
	$left_i:=8
	$top_i:=3
	$height_i:=50
	$gap_i:=6
	$dividerGap_i:=9
	$dividerTop_i:=10
	$dividerHeight_i:=36
End if 

//MARK:- Measure

$items_c:=New collection
$total_i:=$left_i
For ($i; 1; Fnd.Tlbr.UsedObjects_i)
	$item_o:=New object("divider"; Fnd.Tlbr.Types_c[$i-1]=4; "label"; ""; "icon"; ""; "width"; 1)
	
	If ($item_o.divider)
		$total_i:=$total_i-$gap_i+$dividerGap_i+1+$dividerGap_i
		
	Else 
		$item_o.label:=String(Fnd.Tlbr.Labels_c[$i-1])
		$item_o.icon:=Fnd_Tlbr_ModernIcon($i)
		$item_o.menu:=(Fnd.Tlbr.Style_t#"Prefs") & (Fnd.Tlbr.MenuItems_c[$i-1].length>0)
		$textWidth_i:=0
		If ($item_o.label#"")
			OBJECT SET TITLE(*; "Fnd_Tlbr_TextSize"; $item_o.label)
			OBJECT GET BEST SIZE(*; "Fnd_Tlbr_TextSize"; $textWidth_i; $textHeight_i)
		End if 
		
		If ($small_b)
			$item_o.iconOnlyWidth:=26+Choose($item_o.menu; 12; 0)
			$item_o.width:=$textWidth_i+12+Choose($item_o.icon=""; 0; 20)+Choose($item_o.menu; 12; 0)
		Else 
			$item_o.width:=$textWidth_i+8
			If ($item_o.width<40)
				$item_o.width:=40
			End if 
		End if 
		$total_i:=$total_i+$item_o.width+$gap_i
	End if 
	
	$items_c.push($item_o)
End for 

//MARK:- Too wide for the window: the small styles drop labels, from the right

If ($small_b)
	GET WINDOW RECT($windowLeft_i; $windowTop_i; $windowRight_i; $windowBottom_i)
	$available_i:=$windowRight_i-$windowLeft_i-7
	For ($i; $items_c.length-1; 0; -1)
		$item_o:=$items_c[$i]
		If (($total_i>$available_i) & (Not($item_o.divider)) & ($item_o.icon#"") & ($item_o.label#""))
			$item_o.label:=""
			$total_i:=$total_i-$item_o.width+$item_o.iconOnlyWidth
			$item_o.width:=$item_o.iconOnlyWidth
		End if 
	End for 
End if 

//MARK:- Draw

For ($i; 1; $items_c.length)
	$item_o:=$items_c[$i-1]
	
	If ($item_o.divider)
		$name_t:="Fnd_Tlbr_Divider"+String($i)
		$left_i:=$left_i-$gap_i+$dividerGap_i  // Swap the last gap we added for the divider's
		OBJECT MOVE(*; $name_t; $left_i; $dividerTop_i; $left_i; $dividerTop_i+$dividerHeight_i; *)  // No width, or the line slopes
		OBJECT SET VISIBLE(*; $name_t; True)
		$left_i:=$left_i+1+$dividerGap_i
		
	Else 
		$name_t:="Fnd_Tlbr_PictureButton"+String($i)+"_i"
		$icon_t:=$item_o.icon
		$menu_b:=$item_o.menu
		
		OBJECT SET TITLE(*; $name_t; $item_o.label)  // Not in the format, where a semicolon would end it
		// title;picture;background;titlePos;titleVisible;iconVisible;style;hMargin;vMargin;offset;popup;hyperlink;states
		// Style 4 is Custom: Windows draws a hover box of its own on Toolbar (3), over the icon's rollover frame
		OBJECT SET FORMAT(*; $name_t; ";"+$icon_t+";;"+Choose($small_b; "3"; "4")+";"+Choose($item_o.label=""; "0"; "1")+";"+Choose($icon_t=""; "0"; "1")+";4;0;0;0;"+Choose($menu_b; "1"; "0")+";0;4")
		Fnd_Tlbr_Object_Draw($i; Choose($menu_b; "menu"; ""); $left_i; $top_i; $item_o.width; $height_i)
		
		If ((Fnd.Tlbr.Style_t="Prefs") & (Fnd.Tlbr.Names_c[$i-1]=Fnd.Tlbr.CurrentButton_t))
			OBJECT MOVE(*; "Fnd_Tlbr_PrefHighlight"; $left_i; $top_i; $left_i+$item_o.width; $top_i+$height_i; *)
			OBJECT SET VISIBLE(*; "Fnd_Tlbr_PrefHighlight"; True)
		End if 
		$left_i:=$left_i+$item_o.width+$gap_i
	End if 
End for 
