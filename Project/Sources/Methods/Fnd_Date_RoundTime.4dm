//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_RoundTime (time{; option}) --> Time

// Rounds the time.
// The option parameter determines the rounding style:
//   1 : Round up or down to the nearest quarter hour
//   2 : Round down to the nearest quarter hour

// Access: Shared

// Parameters: 
//   $inTime_h : Time : The time to round
//   $inOption_h : Time : The rounding style (optional)

// Returns: 
//   $roundedTime_h : Time : The rounded time

// Created by Dave Batton on May 12, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTime_h : Time; $inOption_h : Time)->$roundedTime_h : Time

var $theTime_time : Time

$theTime_time:=$inTime_h

Case of 
	: (Count parameters<2)
		$theTime_time:=Fnd_Date_RoundTimeNear($theTime_time)
		
	: ($inOption_h=2)
		$theTime_time:=Fnd_Date_RoundTimeDown($theTime_time)
		
	Else 
		$theTime_time:=Fnd_Date_RoundTimeNear($theTime_time)
End case 

$roundedTime_h:=$theTime_time