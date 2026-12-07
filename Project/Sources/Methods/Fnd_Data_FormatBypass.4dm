//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatBypass --> Boolean

// Returns True if the data entry formatting routine should be bypassed. Usually this
//   will be because the user is holding down the bypass key, but there may be
//   other reasons.
// Sets Fnd.Data.formatError to -1 if True is returned.

// Access: Shared

// Parameters: None

// Returns:
//   $bypass_b : Boolean : True if the routine should be bypassed

// Created by Dave Batton on May 13, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$bypass_b : Boolean

var $bypassKey_i : Integer

Fnd_Data_Init

$bypassKey_i:=Storage.Fnd.Data.bypassKey

Case of 
	: ($bypassKey_i=1)
		$bypass_b:=True
		
	: (Macintosh option down & ($bypassKey_i=Option key mask))
		$bypass_b:=True
		Fnd.Data.formatError:=-1
		
	: (Macintosh command down & ($bypassKey_i=Command key mask))
		$bypass_b:=True
		Fnd.Data.formatError:=-1
		
	: (Macintosh control down & ($bypassKey_i=Control key mask))
		$bypass_b:=True
		Fnd.Data.formatError:=-1
		
	: (Shift down & ($bypassKey_i=Shift key mask))
		$bypass_b:=True
		Fnd.Data.formatError:=-1
		
	: (Caps lock down & ($bypassKey_i=Caps lock key mask))
		$bypass_b:=True
		Fnd.Data.formatError:=-1
		
	Else 
		$bypass_b:=False
End case 
