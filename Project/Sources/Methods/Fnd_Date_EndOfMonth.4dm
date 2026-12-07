//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_EndOfMonth (date) --> Date

// Returns the last day of the month passed.

// Access: Shared

// Parameters: 
//   $inThe_date : Date : Any date

// Returns: 
//   $the_date : Date : The last day of the month for the date

// Created by Dave Batton on Apr 28, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inThe_date : Date)->$the_date : Date

$the_date:=$inThe_date

// There's really no reason to call Fnd_Date_Init here.

// Add a month to the input date.
$the_date:=Add to date($the_date; 0; 1; 0)

// Get the first day of that month.
$the_date:=Fnd_Date_YearMonthDayToDate(Year of($the_date); Month of($the_date); 1)

// Get the date of the day before that date.
$the_date:=Add to date($the_date; 0; 0; -1)
