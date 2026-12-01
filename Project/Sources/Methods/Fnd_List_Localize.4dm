//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_Localize

// Passed the localization strings to the General and (if available) Localization components.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 4, 2007
// ----------------------------------------------------

var $component_t; $language_t : Text

$component_t:="Fnd_List"
$language_t:=Fnd_Gen_Info("language")

ARRAY TEXT($lookupCodes_at; 0)
LIST TO ARRAY($component_t; $lookupCodes_at)

ARRAY TEXT($strings_at; 0)
LIST TO ARRAY($component_t+"_"+$language_t; $strings_at)

Fnd_Gen_SetLocalizationStrings($component_t; ->$lookupCodes_at; ->$strings_at)
