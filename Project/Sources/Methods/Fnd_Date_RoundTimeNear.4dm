//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_RoundTimeNear (time) --> Time

// Rounds to the quarter hour. If the time passed in is up to ten minutes
//   after the quarter hour, the time is rounded down. Otherwise it's
//   rounded up.  Won't round up past 23:59.

// Access: Shared

// Parameters: 
//   $inTime_time : Time : The time to round

// Returns: 
//   $time_time : Time : The rounded time

// Created by Dave Batton on May 12, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTime_time : Time)->$time_time : Time

var $time_time_t : Text
var $hours_i; $minutes_i : Integer

$time_time:=$inTime_time

$time_time_t:=String($time_time; HH MM)
$hours_i:=Num(Substring($time_time_t; 1; 2))
$minutes_i:=Num(Substring($time_time_t; 4; 2))

Case of 
	: ($minutes_i<10)
		$minutes_i:=0
	: ($minutes_i<25)
		$minutes_i:=15
	: ($minutes_i<40)
		$minutes_i:=30
	: ($minutes_i<55)
		$minutes_i:=45
	Else 
		$minutes_i:=0
		$hours_i:=$hours_i+1
		If ($hours_i>=24)
			$hours_i:=23
			$minutes_i:=59
		End if 
End case 

$time_time_t:=String($hours_i; "00")+":"+String($minutes_i; "00")
$time_time:=Time($time_time_t)
