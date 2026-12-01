//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CloseWindow (window)

// Asks one window to close, as if it had been closed with Close All: its onClose method,
//   its On Outside Call handler, or a plain CANCEL. The window may veto.
// A prime window with closeable siblings waits: the siblings are asked first, and the
//   prime only once they have all closed. That happens in a background process.
//   Does nothing if the window does not exist.

// Access: Shared

// Parameters:
//   $window_i : Integer : The window reference

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-03
// ----------------------------------------------------

#DECLARE($window_i : Integer)

var $processNumber_i : Integer
var $siblings_c : Collection
var $entry_o : Object

Fnd_Wnd_Init

If (Window process($window_i)>0)
	$entry_o:=Fnd_Wnd_Windows(New object("window"; $window_i)).first()
	$siblings_c:=New collection
	
	If (($entry_o#Null) && Bool($entry_o.prime))
		$siblings_c:=Fnd_Wnd_Windows(New object("process"; $entry_o.process; "closeable"; True; "prime"; False; "disposable"; False))
	End if 
	
	If ($siblings_c.length>0)
		$processNumber_i:=New process("Fnd_Wnd_CloseAllWindows2"; Fnd_Gen_DefaultStackSize; "$Fnd_Wnd_CloseWindow"+String($window_i); $window_i; *)
	Else 
		CALL FORM($window_i; "Fnd_Wnd_CloseRequest"; "one")
	End if 
End if 
