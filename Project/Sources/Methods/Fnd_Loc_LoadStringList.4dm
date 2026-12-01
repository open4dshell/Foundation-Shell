//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_LoadStringList (module name)

// Loads arrays with localized strings.

// Access: Private

// Parameters: 
//   $moduleName_t : Text : The Foundation module name (eg: "Fnd_Dlg")

// Returns: Nothing

// Created by Dave Batton on Jul 15, 2003
// Modified by Dave Batton on May 20, 2004
//   Now load the English list if current language list isn't available.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($moduleName_t : Text)

var $stringsListName_t; $language_t; $translation_t : Text

ARRAY TEXT($codes_at; 0)
ARRAY TEXT($strings_at; 0)

$language_t:=String(Storage.Fnd.Loc.currentLanguage)
$stringsListName_t:=$moduleName_t+"_"+$language_t

// A Foundation module's own strings live in Resources/Translations and are normally
//   loaded by its Init. When a lookup gets there first (a reload in a running
//   session, or a module whose Init has not run), they are loaded here.
$translation_t:=Get 4D folder(Current resources folder)+"Translations"+Folder separator+$moduleName_t+".json"
If (Test path name($translation_t)=Is a document)
	Fnd_Loc_LoadTranslation($moduleName_t)  // Stores through Fnd_Loc_SetLocalizationStrings
	return 
End if 

Fnd_Loc_ListToArray($moduleName_t; ->$codes_at)
Fnd_Loc_ListToArray($stringsListName_t; ->$strings_at)

// If we don't have a localization list for this language, try English.
If ((Size of array($strings_at)#Size of array($codes_at)) & ($language_t#"EN"))
	$stringsListName_t:=$moduleName_t+"_EN"
	Fnd_Loc_ListToArray($stringsListName_t; ->$strings_at)
End if 

Fnd_Loc_StoreStrings($moduleName_t; ->$codes_at; ->$strings_at)  // Stored even when empty, so the next lookup does not load it again.

Case of 
	: ((Size of array($strings_at)=0) & (Size of array($codes_at)=0))
		// Equal lengths, but nothing loaded. A missing host hook has already
		//   been reported by Fnd_Loc_ListToArray, once.
		If (Not(Bool(Storage.Fnd.LocHookMissing)))
			Fnd_Gen_BugAlert2(Current method name; "The \""+$moduleName_t+"\" localization list is missing or empty.")
		End if 
		
	: (Size of array($strings_at)#Size of array($codes_at))
		Fnd_Gen_BugAlert2(Current method name; "There is a problem with the \""+$moduleName_t+"\" localization list.")
End case 
