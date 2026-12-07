//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_SystemDateFormat --> Text

// Returns a string that can be used in If and Case statements to test the
//   current system's date format. It will return Y, M, and D based in a format
//   like this:
//      "M/D/Y" = Month/Day/Year
//      "D/M/Y" = Day/Month/Year

// Access: Shared

// Parameters: None

// Returns: 
//   $dateFormat_t : Text : The date format

// Created by Dave Batton on May 2, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


// There's really no reason to call Fnd_Date_Init here.

#DECLARE()->$dateFormat_t : Text

$dateFormat_t:=Replace string(Replace string(Replace string(String(!1776-10-20!; Internal date short special); "10"; "M"); "20"; "D"); "1776"; "Y")

