//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_CloseAllWindows ({wait?}) --> Boolean

// This process tries to tell all of the other processes to close their windows.
// Called as a new process from Fnd_Shell_Quitter, and when the user Option-clicks
//   a window's close box.
// If the wait parameter is passed and is True, this process will wait until all of the
//   windows have been closed, and then return True.  If it takes too long for the windows
//   to close, or the user cancels the closing, then False is returned.
// Do not pass True to this routine from a process that's displaying a window that
//   needs to be closed.  It won't work properly.

// Access: Shared

// Parameters:
//   $wait_b : Boolean : Wait for all windows to close? (optional)

// Returns:
//   $completed_b : Boolean : Did all windows close?

// Created by Dave Batton on Sep 8, 2003
// WBS 4 November 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-12 - during a quit, logs the windows it waits for
// ----------------------------------------------------

#DECLARE($wait_b : Boolean)->$completed_b : Boolean

var $processNumber_i; $nextLog_i : Integer

If (Count parameters=0)
	$wait_b:=False
End if 

Fnd_Wnd_Init

$completed_b:=True

Use (Storage.Fnd.Wnd)
	Storage.Fnd.Wnd.closing:=True
End use 

$processNumber_i:=New process("Fnd_Wnd_CloseAllWindows2"; Fnd_Gen_DefaultStackSize; "$Fnd_Wnd_CloseAllWindows"; *)

If ($wait_b)  // Wait for the new process to finish.
	
	$nextLog_i:=Tickcount+180
	Repeat
		DELAY PROCESS(Current process; 10)
		If ((Tickcount>=$nextLog_i) & (Fnd_Gen_QuitNow))  // Every 3 seconds, so a stalled quit shows what it waits for
			Fnd_Shell_ShutdownLog("Waiting for windows to close: "+Fnd_Wnd_Windows(New object("closeable"; True)).extract("title").join(", "))
			$nextLog_i:=Tickcount+180
		End if
	Until (Not(Bool(Storage.Fnd.Wnd.closing)))
	
	If (Fnd_Wnd_Windows(New object("closeable"; True)).length#0)
		$completed_b:=False
	End if 
End if 
