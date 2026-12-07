//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en","shared":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_Shutdown
//
// Call after producers stop; queue local flush/close/stop without waiting.
//
// Access: Shared
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE()
Fnd_Log_Init
If (Application type=4D Remote mode)
	Fnd_Log_ServerControl("flush"; ""; True)
End if
// stopping covers the window from this request to the last writer ending, and is
// raised only when a writer is active, since only a writer's stop clears it.
var $key_t : Text
var $active_b : Boolean
Use (Storage.Fnd.Log)
	For each ($key_t; Storage.Fnd.Log.workers)
		$active_b:=$active_b || (Storage.Fnd.Log.workers[$key_t]=True)
	End for each 
	// Tested and set in one Use: a writer ending in between would leave it raised.
	If ($active_b)
		Storage.Fnd.Log.stopping:=True
	End if 
End use 
// Each queued stop flushes and closes its worker. Never wait on a worker
// during application shutdown; late cross-worker fallbacks are best effort.
Fnd_Log_StopLogWriter
