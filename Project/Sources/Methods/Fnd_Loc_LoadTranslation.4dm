//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_LoadTranslation (Module {; language })

// Loads the Localization Strings for the component
// If the language parameter is not passed then the system language will be used

// Access: Shared

// Parameters: 
//   $component_t : TEXT : The Foundation module
//   $inLanguage_t : TEXT : Language to use (optional)

// Created by Wayne Stewart (2020-09-22)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($component_t : Text; $inLanguage_t : Text)

var $CurrentItem_i; $NumberOfItems_i : Integer
var $FilePath_t; $language_t : Text
var $Object_o; $TranslationObject_o : Object

ARRAY TEXT($lookupCodes_at; 0)
ARRAY TEXT($strings_at; 0)


If (Count parameters=2)
	$language_t:=$inLanguage_t
Else 
	$language_t:=Fnd_Gen_Info("language")
End if 


$FilePath_t:=Get 4D folder(Current resources folder)+"Translations"+Folder separator+$component_t+".json"

If (Test path name($FilePath_t)=Is a document)
	$Object_o:=Fnd_Obj_LoadFromFile($FilePath_t)
	$TranslationObject_o:=$Object_o[$language_t]
	
	OB GET PROPERTY NAMES($TranslationObject_o; $lookupCodes_at)
	$NumberOfItems_i:=Size of array($lookupCodes_at)
	
	For ($CurrentItem_i; 1; $NumberOfItems_i)
		APPEND TO ARRAY($strings_at; $TranslationObject_o[$lookupCodes_at{$CurrentItem_i}])
	End for 
End if 


Fnd_Gen_SetLocalizationStrings($component_t; ->$lookupCodes_at; ->$strings_at)
