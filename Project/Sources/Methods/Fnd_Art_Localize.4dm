//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_Localize

// Passes the Fnd_Art localization strings to the General and Localization modules.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-25
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe
// ----------------------------------------------------

var $component_t; $language_t : Text

$component_t:="Fnd_Art"
$language_t:=Fnd_Gen_Info("language")

ARRAY TEXT($lookupCodes_at; 0)
Fnd_Gen_ListToArray($component_t; ->$lookupCodes_at)

ARRAY TEXT($strings_at; 0)
Fnd_Gen_ListToArray($component_t+"_"+$language_t; ->$strings_at)

Fnd_Gen_SetLocalizationStrings($component_t; ->$lookupCodes_at; ->$strings_at)
