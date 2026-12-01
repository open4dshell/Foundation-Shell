//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Control
//
// Send flush/close/stop to the owners; no queue interrogation.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($action_t : Text; $label_t : Text; $all_b : Boolean)
Fnd_Log_Init
var $workers_o; $log_o : Object
var $worker_t; $path_t : Text
If ($all_b)
    Use (Storage.Fnd.Log)
        $workers_o:=OB Copy(Storage.Fnd.Log.workers)
    End use
    For each ($worker_t; $workers_o)
        If ($workers_o[$worker_t])
            CALL WORKER($worker_t; "Fnd_Log_WorkerControl"; $action_t; "")
        End if
    End for each
Else
    If ($label_t="")
        $log_o:=New object("folderPath"; Storage.Fnd.Log.logsFolder; "fileName"; Storage.Fnd.Log.defaultLog; "dedicated"; False)
    Else
        $log_o:=Storage.Fnd.Logs[$label_t]
    End if
    If ($log_o#Null)
        $worker_t:=Fnd_Log_WorkerFor($log_o.folderPath; $log_o.fileName; Bool($log_o.dedicated))
        $path_t:=Folder($log_o.folderPath; fk platform path).platformPath+$log_o.fileName
        CALL WORKER($worker_t; "Fnd_Log_WorkerControl"; $action_t; $path_t)
    End if
End if
