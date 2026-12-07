//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_YearMonthDayToDate (year; month; day) --> Date

// Converts the year, month, and day into a 4D date.
// Works with either a two or four digit year.
// Works regardless of the system's date format or the default century setting.

// Out of range parts roll over rather than being refused, which is deliberate:
// month 13 gives January of the next year, day 0 gives the last day of the
// previous month, and 31 February gives 3 March. Programmatic callers rely on
// this — Fnd_Date_EndOfMonth is day 0 of the following month. Pass through
// Fnd_Date_StringToDate instead when the input came from a person, since that
// one refuses a month above 12 or a day above 31.

// Access: Shared

// Parameters: 
//   $inYear_i : Longint : Year (2 or 4 digits)
//   $month_i : Longint : Month
//   $day_i : Longint : Day

// Returns: 
//   $result_date : Date : The date

// Created by Dave Batton on May 2, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inYear_i : Integer; $month_i : Integer; $day_i : Integer)->$result_date : Date

var $year_i : Integer
var $dateStr_t : Text

$year_i:=$inYear_i

// There's really no reason to call Fnd_Date_Init here.

// Handle 2 digit dates here. Make it a 4 digit date.
// This technique works for any system date format.
If ($year_i<100)
	$dateStr_t:=String(!1776-01-02!; Internal date short)
	$dateStr_t:=Replace string($dateStr_t; "1776"; String($year_i; "00"))
	$year_i:=Year of(Date($dateStr_t))
End if 

$result_date:=Add to date(!1900-01-01!; $year_i-1900; $month_i-1; $day_i-1)
