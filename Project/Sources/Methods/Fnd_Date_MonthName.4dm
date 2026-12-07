//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_MonthName (month number) --> Text

// Returns the name of the month with the specified number.
// This routine will use Foundation's Localization routine, if it's available,
//   to return the localized month name.  If the Fnd_Loc component is
//   not available, the name will be localized using 4D's language.

// Access: Shared

// Parameters: 
//   $monthNum_i : Longint : 1 thorugh 12

// Returns: 
//   $monthName_t : Text : The name of the month

// Created by Dave Batton on May 2, 2004
// Modified by Dave Batton on Sep 27, 2004
//   Fixed a stupid error that caused this routine to always return "Error."
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($monthNum_i : Integer)->$monthName_t : Text

var $internalLabel_t; $language_t : Text


Fnd_Date_Init

$language_t:=Fnd_Loc_LanguageCode

If (Storage.Fnd.Date.months[$language_t]=Null)
	Fnd_Gen_RunCooperative("Fnd_Date_LoadMonths"; $language_t)
End if 

Case of 
	: (($monthNum_i<1) | ($monthNum_i>12))  // DB040927
		$monthName_t:="Error"
		
	: ((Storage.Fnd.Date.months[$language_t]=Null) || (Storage.Fnd.Date.months[$language_t].length=0))  // Check that a localised version of the months exist
		// Get the localized version.
		// 4D stores these in the resource fork, but we can't use that
		//   and use Foundation's localization routines too.  So we do this.
		$internalLabel_t:="Month"+String($monthNum_i; "00")
		$monthName_t:=Fnd_Loc_GetString("Fnd_Date"; $internalLabel_t)
	Else 
		// Just get it from the 4D resource fork.
		$monthName_t:=Storage.Fnd.Date.months[$language_t][$monthNum_i-1]
End case 
