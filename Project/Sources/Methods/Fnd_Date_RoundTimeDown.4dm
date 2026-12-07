//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Date","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Date_RoundTimeDown (time) --> Time

// Rounds the time down to the nearest quarter hour.

// Access: Shared

// Parameters: 
//   $inTime : Time : The time to round

// Returns: 
//   $time : Time : The rounded time

// Created by Dave Batton on May 12, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTime : Time)->$time : Time

var $timeStr : Text
var $hours; $minutes : Integer

$time:=$inTime

$timeStr:=String($time; HH MM)
$hours:=Num(Substring($timeStr; 1; 2))
$minutes:=Num(Substring($timeStr; 4; 2))

Case of 
	: ($minutes<15)
		$minutes:=0
	: ($minutes<30)
		$minutes:=15
	: ($minutes<45)
		$minutes:=30
	Else 
		$minutes:=45
End case 

$timeStr:=String($hours; "00")+":"+String($minutes; "00")
$time:=Time($timeStr)
