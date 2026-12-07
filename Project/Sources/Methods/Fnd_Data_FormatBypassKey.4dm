//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatBypassKey ({key}) --> Longint

// Pass a key mask to set a new bypass key.
// Pass 0 to disable the bypass option.
// Pass 1 to always bypass the format routines (turn off formatting).
// Returns the currently set bypass key.
// Bypass key can be any of these 4D constants:
//   Option key mask (default)
//   Command key mask
//   Control key mask
//   Shift key mask
//   Caps lock key mask

// The setting is shared, so it applies to every process in the host.

// Access: Shared

// Parameters:
//   $inKey_i : Longint : The new bypass key mask (optional)

// Returns:
//   $userBypassKeyMask_i : Longint : The current bypass key mask

// Created by Dave Batton on May 17, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inKey_i : Integer)->$userBypassKeyMask_i : Integer

Fnd_Data_Init

If (Count parameters>=1)
	Use (Storage.Fnd.Data)
		Storage.Fnd.Data.bypassKey:=$inKey_i
	End use 
	
End if 

$userBypassKeyMask_i:=Storage.Fnd.Data.bypassKey
