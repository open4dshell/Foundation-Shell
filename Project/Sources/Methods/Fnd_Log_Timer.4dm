//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Timer
//
// Poll active writers twice a second; never owns their buffers.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($token_t : Text)
Fnd_Log_Init
var $worker_t : Text
// Bool: quitting clears Storage while this excluded-from-quit loop still runs, and Null && x is Null, not False
While (Bool(Storage.Fnd.Log.timerActive) && (Storage.Fnd.Log.timerToken=$token_t))
    Use (Storage.Fnd.Log)
        If (Not(Storage.Fnd.Log.stopping))
            For each ($worker_t; Storage.Fnd.Log.workers)
                If (Storage.Fnd.Log.workers[$worker_t] && (Storage.Fnd.Log.tickPending[$worker_t]#True))
                    Storage.Fnd.Log.tickPending[$worker_t]:=True
                    CALL WORKER($worker_t; "Fnd_Log_FlushBuffers"; ""; True)
                End if
            End for each
        End if
    End use
    DELAY PROCESS(Current process; 30)
End while
