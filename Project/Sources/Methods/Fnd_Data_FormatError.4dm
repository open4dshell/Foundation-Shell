//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatError --> Longint

// Allows the developer to detect if any of the data formatting routines
//   had a problem trying to format data.

// ```
//    0  The last call formatted the value
//    1  The last call could not work out how to format the value
//   -1  The last call was bypassed because the bypass key was down
// ```

// The value is per process, and each formatting method resets it before it
//   starts, so read it immediately after the call it belongs to.

// Access: Shared

// Parameters: None

// Returns:
//   $lastFormatError_i : Longint : Last formatting error

// Created by Dave Batton on May 13, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$lastFormatError_i : Integer

Fnd_Data_Init

$lastFormatError_i:=Fnd.Data.formatError
