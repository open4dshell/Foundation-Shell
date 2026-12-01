//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_Unregister ({window})

// Removes a window from the window registry. With no parameter it removes the current
//   process's most recently registered window, which is the one CLOSE WINDOW would close.
//   Does nothing if there is no such entry.

// Access: Shared

// Parameters:
//   $window_i : Integer : The window reference (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

#DECLARE($window_i : Integer)

var $i; $index_i : Integer
var $entry_o : Object

Fnd_Wnd_Init

$index_i:=-1

Use (Storage.Fnd.Wnd.windows)
	Fnd_Wnd_Purge
	
	For ($i; Storage.Fnd.Wnd.windows.length-1; 0; -1)
		$entry_o:=Storage.Fnd.Wnd.windows[$i]
		
		If ($index_i=-1)
			If (Count parameters=0)
				If ($entry_o.process=Current process)
					$index_i:=$i
				End if 
			Else 
				If ($entry_o.window=$window_i)
					$index_i:=$i
				End if 
			End if 
		End if 
	End for 
	
	If ($index_i>=0)
		Storage.Fnd.Wnd.windows.remove($index_i)
	End if 
	
End use 
