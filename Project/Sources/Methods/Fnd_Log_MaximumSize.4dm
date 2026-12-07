//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_MaximumSize {(Maximum size)} --> Longint

// Allows you set the maximum size of log files
// before they are rolled over.
// Pass 0 to indicate 'do not rollover'

// A log file will be rolled over and renamed with a
// timestamp (local timezone) that indicates the time of rollover
// The rolled over log will then be compressed (zip) and deleted

// Eg. "Sales.log" will become 
//      "Sales (2021-08-11T103809).log.zip"

// Access: Shared

// Parameters: 
//   $inMaximumSize_i : Longint : Maximum size in bytes (optional)

// Returns: 
//   $logMaximumSize_i : Longint : Maximum size

// Created by Wayne Stewart (2021-08-09)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inMaximumSize_i : Integer)->$logMaximumSize_i : Integer

Fnd_Log_Init

If (Count parameters=1)
	Use (Storage.Fnd.Log)
		Storage.Fnd.Log.maxLogSize:=$inMaximumSize_i
	End use 
End if 

$logMaximumSize_i:=Storage.Fnd.Log.maxLogSize