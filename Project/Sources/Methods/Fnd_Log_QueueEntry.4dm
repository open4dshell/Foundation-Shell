//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_QueueEntry
//
// Queue an already-routed entry to the file owner.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($entry_o : Object)
Fnd_Log_Init
var $worker_t : Text
If (Not(Storage.Fnd.Log.stopping) || Bool($entry_o.internalFallback))
    $worker_t:=Fnd_Log_WorkerFor($entry_o.folder; $entry_o.file; $entry_o.dedicated)
    CALL WORKER($worker_t; "Fnd_Log_BufferEntry"; $entry_o)
End if
