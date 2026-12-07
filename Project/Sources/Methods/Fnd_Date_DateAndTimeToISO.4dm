//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_DateAndTimeToISO (date{; time}) --> Text

// Returns an ISO 8601 formatted date or date-time value.
// If only a date is supplied, a calendar date is returned: YYYY-MM-DD
// If both date and time are supplied, a date-time value is returned: YYYY-MM-DDThh:mm:ss
// If both are passed but the date is !00/00/00! then only the time is returned: hh:mm:ss

// For more information:
//   <http://www.iso.org/iso/en/prods-services/popstds/datesandtime.html>

// Access: Shared

// Parameters: 
//   $date_d : Date : A date
//   $inTime_h : Time : A time (optional)

// Returns: 
//   $isoTimestamp_t : Text : The date-time stamp

// Created by Dave Batton on Jan 7, 2005
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($date_d : Date; $inTime_h : Time)->$isoTimestamp_t : Text

If ($date_d=!00-00-00!)
	
	// The built-in cannot serve this case: String(!00-00-00!; ISO date; $time)
	//   always gives "0000-00-00T00:00:00" and loses the time altogether.
	If (Count parameters>=2)
		$isoTimestamp_t:=String($inTime_h; HH MM SS)
		
	Else 
		// Was "0000-00-00", which is not a date any reader will accept —
		//   Fnd_Date_ISOtoDate reads it back as a date in 1899. Empty round
		//   trips to the null date, which is what the caller had.
		$isoTimestamp_t:=""
		
	End if 
	
	return 
	
End if 

// Built from the date's parts, not String(date; ISO date): 4D 21 R returns
//   zeros from that command for dates up to 1900-01-01.
$isoTimestamp_t:=(String(Year of($date_d); "0000")+"-")+(String(Month of($date_d); "00")+"-")+String(Day of($date_d); "00")

If (Count parameters>=2)
	$isoTimestamp_t:=$isoTimestamp_t+("T"+String($inTime_h; HH MM SS))
	
End if 