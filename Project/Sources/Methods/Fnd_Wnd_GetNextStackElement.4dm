//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_GetNextStackElement --> Number

// Gets (and reserves) the number of the next available slot in the window
//   cascade. The slot's position is the seed plus (slot-1) times the offset.

// Access: Private

// Parameters: None

// Returns: 
//   $0 : Longint : The cascade slot number to use, from 1

// Created by Dave Batton on Sep 9, 2003
// Modified by Dave Batton on Feb 19, 2005
//   Now uses a semaphore when accessing the IP arrays.
// Modified by Dave Batton on Mar 23, 2006
//   Changed the semaphore timeout to a variable.
//   Now displays a BugAlert if the semaphore times-out.
// WBS 8 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$slot_i : Integer

var $i : Integer
var $entry_o : Object

Fnd_Wnd_Init

Use (Storage.Fnd.Wnd.windows)
	Fnd_Wnd_Purge
	
	// The highest slot still held by a window or a reservation, plus one.
	For ($i; 0; Storage.Fnd.Wnd.windows.length-1)
		$entry_o:=Storage.Fnd.Wnd.windows[$i]
		
		If ($entry_o.slot>$slot_i)
			$slot_i:=$entry_o.slot
		End if 
	End for 
	
	$slot_i:=$slot_i+1
	
	// Reserve it now, so two processes are never handed the same slot.
	Storage.Fnd.Wnd.windows.push(New shared object("window"; 0; "process"; Current process; "slot"; $slot_i))
End use 
