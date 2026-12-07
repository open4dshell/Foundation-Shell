//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_WorkerControl
//
// Drain buffers before closing handles; acknowledge stop then terminate this worker.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($action_t : Text; $path_t : Text)
Fnd_Log_Init
Fnd_Log_FlushBuffers($path_t; False)
var $i : Integer
var $docRef_h : Time
var $key_t : Text
var $active_b : Boolean
If ($action_t#"flush")
    For ($i; Fnd.Log.paths.length-1; 0; -1)
        If (($path_t="") || (String(Fnd.Log.paths[$i])=$path_t))
            $docRef_h:=Fnd.Log.docRefs[$i]  // A Time variable, as 4D will not take the collection element itself
            CLOSE DOCUMENT($docRef_h)
            Fnd.Log.paths.remove($i)
            Fnd.Log.docRefs.remove($i)
        End if
    End for
End if
If ($action_t="stop")
    Use (Storage.Fnd.Log)
        Storage.Fnd.Log.workers[Current process name]:=False
        Storage.Fnd.Log.tickPending[Current process name]:=False
        For each ($key_t; Storage.Fnd.Log.workers)
            $active_b:=$active_b || (Storage.Fnd.Log.workers[$key_t]=True)
        End for each
        If (Not($active_b))
            Storage.Fnd.Log.stopping:=False
        End if
    End use
    KILL WORKER
End if
