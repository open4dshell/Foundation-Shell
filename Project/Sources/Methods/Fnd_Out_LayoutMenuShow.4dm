//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_LayoutMenuShow ($items_c : Collection; $left_i : Integer; $bottom_i : Integer) --> Integer

// Pops up the Layout menu at the given point of the current form and returns the position of the chosen item.

// Access: Private

// Parameters:
//   $items_c : Collection : Items from Fnd_Out_LayoutPopupValues: {text; kind; enabled; current}
//   $left_i : Integer : Left of the menu, in pixels of the current form's coordinate system
//   $bottom_i : Integer : Top of the menu, in the same coordinate system (the bottom of the button)

// Returns:
//   $0 : Integer : 0-based position in $items_c of the chosen item, or -1 when the menu was dismissed

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($items_c : Collection; $left_i : Integer; $bottom_i : Integer)->$index_i : Integer

var $menu_t; $chosen_t; $default_t : Text
var $item_o : Object
var $i_i : Integer

$index_i:=-1

$default_t:=""  // The layout in force opens highlighted
For ($i_i; 0; $items_c.length-1)
	If (Bool($items_c[$i_i].current))
		$default_t:=String($i_i)
	End if
End for

$menu_t:=Create menu  // Released at the end of this method; nothing may exit or call out in between
For ($i_i; 0; $items_c.length-1)
	$item_o:=$items_c[$i_i]
	If ($item_o.kind="separator")
		APPEND MENU ITEM($menu_t; "-")
	Else
		APPEND MENU ITEM($menu_t; $item_o.text; *)  // The * keeps a layout name literal
		SET MENU ITEM PARAMETER($menu_t; -1; String($i_i))
		If (Not(Bool($item_o.enabled)))
			DISABLE MENU ITEM($menu_t; -1)
		End if
		If (Bool($item_o.current))
			SET MENU ITEM MARK($menu_t; -1; Char(18))
		End if
	End if
End for
$chosen_t:=Dynamic pop up menu($menu_t; $default_t; $left_i; $bottom_i)
RELEASE MENU($menu_t)

If ($chosen_t#"")
	$index_i:=Num($chosen_t)
End if
