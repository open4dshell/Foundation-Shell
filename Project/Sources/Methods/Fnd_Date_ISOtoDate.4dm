//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_ISOtoDate (date string) --> Date

// Retrieves the date value from an ISO 8601 formatted date. The input
//   can be in either of these formats:
//      YYYY-MM-DD
//      YYYY-MM-DDThh:mm:ss

// Access: Shared

// Parameters: 
//   $isoDate_t : Text : An ISO format date

// Returns: 
//   $date_d : Date : The date

// Created by Dave Batton on Jan 7, 2005
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($isoDate_t : Text)->$date_d : Date

var $year_t; $month_t; $day_t : Text


If (Length($isoDate_t)>=10)
	$year_t:=Substring($isoDate_t; 1; 4)
	$month_t:=Substring($isoDate_t; 6; 2)
	$day_t:=Substring($isoDate_t; 9; 2)
	$date_d:=Fnd_Date_YearMonthDayToDate(Num($year_t); Num($month_t); Num($day_t))
Else 
	$date_d:=!00-00-00!
End if 
