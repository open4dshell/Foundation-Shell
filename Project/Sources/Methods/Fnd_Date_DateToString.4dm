//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_DateToString (date{; relative to date{; format}}) --> Text

// Returns a blank string if the date = !00/00/00!
// Returns "Today", "Tomorrow", or "Yesterday" if appropriate. This is localized
//   if the Localization component is available.
// Otherwise returns a short date string.

// Access: Shared

// Parameters: 
//   $input_date : Date : The date to convert to a string
//   $inRelativeTo_date : Date : The relative date (optional)
//   $inDateFormat_t : Text : The date format (eg. "M/D/Y") (optional)

// Returns: 
//   $outputDate_t : Text : The date as a string

// Created by Dave Batton on Apr 28, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($input_date : Date; $inRelativeTo_date : Date; $inDateFormat_t : Text)->$outputDate_t : Text

var $dateFormat_t; $month_t; $day_t; $year_t : Text
var $relativeTo_date : Date


Fnd_Date_Init

If (Count parameters>=2)
	$relativeTo_date:=$inRelativeTo_date
	If (Count parameters>=3)
		$dateFormat_t:=$inDateFormat_t
	Else 
		$dateFormat_t:=Fnd_Date_SystemDateFormat
	End if 
Else 
	$relativeTo_date:=Current date
	$dateFormat_t:=Fnd_Date_SystemDateFormat
End if 

Case of 
		// Tested first, or a null date measured against a null relative date — an
		//   uninitialised date variable on both sides — matches the Today case and
		//   reads as "Today" rather than as nothing at all.
	: ($input_date=!00-00-00!)
		$outputDate_t:=""
		
	: ($input_date=$relativeTo_date)
		$outputDate_t:=Fnd_Gen_GetString("Fnd_Date"; "Today")
		
	: ($input_date=($relativeTo_date+1))
		$outputDate_t:=Fnd_Gen_GetString("Fnd_Date"; "Tomorrow")
		
	: ($input_date=($relativeTo_date-1))
		$outputDate_t:=Fnd_Gen_GetString("Fnd_Date"; "Yesterday")
		
	Else 
		$year_t:=String(Year of($input_date))
		$month_t:=String(Month of($input_date))
		$day_t:=String(Day of($input_date))
		$outputDate_t:=Replace string(Replace string(Replace string($dateFormat_t; "M"; $month_t); "D"; $day_t); "Y"; $year_t)
End case 
