//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_SetLocalizationStrings (component code; ->lookup codes; ->strings)

// Allows a component to use its Fnd4-style localization strings.
// Similar to Fnd_Loc_LoadStringList, but designed to work with Fnd5 components.

// Access: Shared

// Parameters: 
//   $component_t : Text : The component code (e.g.: "Fnd_Menu")
//   $lookupCodes_ptr : Pointer : A text array of translation lookup codes
//   $strings_ptr : Pointer : A text array of localized strings

// Returns: Nothing

// Created by Dave Batton on Sep 25, 2007
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($component_t : Text; $lookupCodes_ptr : Pointer; $strings_ptr : Pointer)

Fnd_Loc_Init

Fnd_Loc_StoreStrings($component_t; $lookupCodes_ptr; $strings_ptr)

If ((Size of array($strings_ptr->)=0) | (Size of array($strings_ptr->)#Size of array($lookupCodes_ptr->)))
	Fnd_Gen_BugAlert2(Current method name; "There is a problem with the \""+$component_t+"\" localization list.")
End if 
