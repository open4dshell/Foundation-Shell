//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Button_Menu (button name; ->menu items array)

// Adds a menu to the specified button.

// Access: Shared

// Parameters: 
//   $buttonName_t : Text : The button name
//   $menuItems_ptr : Pointer : Array of menu items

// Returns: Nothing

// Created by Dave Batton on Nov 7, 2005
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($buttonName_t : Text; $menuItems_ptr : Pointer)

var $objectNumber_i : Integer
var $menuItems_c : Collection

Fnd_Tlbr_Init

$objectNumber_i:=Fnd_Tlbr_Object_GetNumber($buttonName_t)

If ($objectNumber_i>0)  // Don't worry if we don't find it. There are reasons it may not exist.
	$menuItems_c:=New collection
	ARRAY TO COLLECTION($menuItems_c; $menuItems_ptr->)
	Fnd.Tlbr.MenuItems_c[$objectNumber_i-1]:=$menuItems_c
	
End if 