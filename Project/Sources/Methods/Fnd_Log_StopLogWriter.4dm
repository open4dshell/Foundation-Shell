//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_StopLogWriter

// Call this method to stop the Log Writer worker
// The worker will restart if needed automatically
// An omitted or False parameter queues the stop behind pending writes.

// Access: Private

// Parameters:
//   $closeDirectly_b : Boolean : True to close the logs here and kill the worker,
//      False to hand the job to the worker itself (optional)

// Returns: Nothing

// Created by Wayne Stewart (2018-08-06)
// Mod by Wayne Stewart, (2021-08-10) - Close logs here now rather than in terminating method
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($closeDirectly_b : Boolean)
If ((Count parameters>0) && $closeDirectly_b)
	Fnd_Log_WorkerControl("stop"; "")
Else 
	Fnd_Log_Init
	Use (Storage.Fnd.Log)
		Storage.Fnd.Log.timerActive:=False
		Storage.Fnd.Log.timerToken:=""
	End use 
	Fnd_Log_Control("stop"; ""; True)
End if 
