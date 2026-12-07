//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_ISOtoTime (date-time string) --> Time

// Retrieves the time value from an ISO 8601 formatted date-time string. The input
//   must be in the YYYY-MM-DDThh:mm:ss or hh:mm:ss format.

// Access: Shared

// Parameters: 
//   $inIsoDateTime_t : Text : An ISO format date-time or time string

// Returns: 
//   $time_time : Date : The time

// Created by Dave Batton on Jan 7, 2005
// Modified by Dave Batton on Mar 30, 2005
//   Now this routine can handle a time-only value too: hh:mm:ss
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inIsoDateTime_t : Text)->$time_time : Time

var $isoDateTime_t : Text
var $hour_t; $minute_t; $second_t : Text

$isoDateTime_t:=$inIsoDateTime_t

// Anything after the seconds — ".mmm", a "Z", an offset — is not part of the
//   time of day, so it comes off first. Only length 19 was accepted before,
//   which meant Fnd_Date_ISOtoTime(Fnd_Date_LocalTimestamp) returned midnight:
//   the module could not read its own stamp.
If ((Length($isoDateTime_t)>19) && (Position("T"; $isoDateTime_t)=11))
	$isoDateTime_t:=Substring($isoDateTime_t; 1; 19)
End if 

// 4D's Time() would read the rest of these, but not safely: given a bare date
//   it takes the digits as hours, minutes and seconds rather than refusing, and
//   given a trailing Z it converts from UTC to local. The characters are read
//   as written here.
If (Length($isoDateTime_t)=19)
	// It has both a date and time. Strip off the date, keep the time.
	$isoDateTime_t:=Substring($isoDateTime_t; 12)
End if 

If (Length($isoDateTime_t)=8)
	$hour_t:=Substring($isoDateTime_t; 1; 2)
	$minute_t:=Substring($isoDateTime_t; 4; 2)
	$second_t:=Substring($isoDateTime_t; 7; 2)
	$time_time:=Time($hour_t+":"+$minute_t+":"+$second_t)
	
Else 
	$time_time:=?00:00:00?
End if 
