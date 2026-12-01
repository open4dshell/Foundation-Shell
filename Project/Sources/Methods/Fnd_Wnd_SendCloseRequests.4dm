//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_SendCloseRequests ({process number})

// Marks the frontmost window of the current process (or of the process passed)
//   as one that should be closed if the user option-closes a window or selects
//   Close All Windows from a menu. A window already marked is not added again.
//   If the current process has no window yet, the next one it opens with
//   Fnd_Wnd_OpenWindow or Fnd_Wnd_OpenFormWindow is marked. Nothing happens if another
//   process has no window. See Fnd_Wnd_Register for the prime window, which this
//   claims in the same way.

// Access: Shared

// Parameters: 
//   $processNumber_i : Longint : Process number (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 12, 2003
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($processNumber_i : Integer)

var $windowRef_i : Integer

If (Count parameters=0)
	$processNumber_i:=Current process
End if 

Fnd_Wnd_Init

If (Process state($processNumber_i)>=0)  // Don't bother with processes that aren't running.
	$windowRef_i:=Fnd_Wnd_GetProcessWindowRef($processNumber_i)
	
	If ($windowRef_i#0)
		Fnd_Wnd_Register($windowRef_i; New object("closeable"; True))  // Records the target's own process name.
	Else
		If ($processNumber_i=Current process)
			Fnd.Wnd.closeOnOpen:=True  // Called at the top of a process, before its window; Fnd_Wnd_OpenWindow honours it
		End if
	End if
End if 
