//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_Date_LoadMonths (language)

// Puts 4D's own month names in Storage.Fnd.Date.months, under the language code, for
//   Fnd_Date_MonthName. The collection is empty when Foundation has its own names for
//   that language. Reading either is not thread-safe, so this runs through
//   Fnd_Gen_RunCooperative.

// Access: Private

// Parameters:
//   $language_t : Text : The language code

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($language_t : Text)

var $i : Integer
var $names_c : Collection

Fnd_Init  // May be running in its own process

$names_c:=New collection

If (Not(Fnd_List_DoesListExist("Fnd_Date_"+$language_t)))
	For ($i; 1; 12)
		$names_c.push(Get indexed string(11; 12+$i))
	End for 
End if 

Use (Storage.Fnd.Date.months)
	Storage.Fnd.Date.months[$language_t]:=$names_c.copy(ck shared; Storage.Fnd.Date.months)
End use 
