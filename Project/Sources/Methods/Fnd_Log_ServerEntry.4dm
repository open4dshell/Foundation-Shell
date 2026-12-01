//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en","executedOnServer":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_ServerEntry
//
// Route server files/records using server-owned paths and worker registry.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($entry_o : Object)
Fnd_Log_Init
var $log_o : Object
// The server owns paths and workers; never use a client filesystem path here.
If ($entry_o.logLabel="")
    $entry_o.folder:=Storage.Fnd.Log.logsFolder
    $entry_o.file:=Storage.Fnd.Log.defaultLog
Else
    Fnd_Log_DeclareLog($entry_o.logLabel; ""; ""; $entry_o.settings; $entry_o.dedicated)
    $log_o:=Storage.Fnd.Logs[$entry_o.logLabel]
    $entry_o.folder:=$log_o.folderPath
    $entry_o.file:=$log_o.fileName
    $entry_o.dedicated:=Bool($log_o.dedicated)
End if
If ($entry_o.destinations=2)
    $entry_o.destinations:=1
End if
Fnd_Log_QueueEntry($entry_o)
