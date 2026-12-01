//%attributes = {"invisible":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Purge

// Removes from the window registry every entry whose window has closed or whose
//   process has ended. Safe to call inside or outside a Use on the registry.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

var $i : Integer
var $live_b : Boolean
var $entry_o : Object

Fnd_Wnd_Init

Use (Storage.Fnd.Wnd.windows)
	
	// Backwards, so removing an entry does not disturb the counter.
	For ($i; Storage.Fnd.Wnd.windows.length-1; 0; -1)
		$entry_o:=Storage.Fnd.Wnd.windows[$i]
		
		If ($entry_o.window#0)
			$live_b:=(Window process($entry_o.window)=$entry_o.process)
		Else   // A reserved cascade slot: no window yet, so the process has to be alive.
			$live_b:=(Process state($entry_o.process)>=0)
		End if 
		
		If (Not($live_b))
			Storage.Fnd.Wnd.windows.remove($i)
		End if 
	End for 
	
End use 
