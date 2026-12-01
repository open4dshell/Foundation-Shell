//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Date","lang":"en"}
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
// ----------------------------------------------------

#DECLARE($monthNum_i : Integer)->$monthName_t : Text

var $internalLabel_t : Text


Fnd_Date_Init

Case of 
	: (($monthNum_i<1) | ($monthNum_i>12))  // DB040927
		$monthName_t:="Error"
		
	: (Fnd_List_DoesListExist("Fnd_Date_"+Fnd_Loc_LanguageCode))  // Check that a localised version of the months exist
		// Get the localized version.
		// 4D stores these in the resource fork, but we can't use that
		//   and use Foundation's localization routines too.  So we do this.
		$internalLabel_t:="Month"+String($monthNum_i; "00")
		$monthName_t:=Fnd_Loc_GetString("Fnd_Date"; $internalLabel_t)
	Else 
		// Just get it from the 4D resource fork.
		$monthName_t:=Get indexed string(11; 12+$monthNum_i)
End case 
