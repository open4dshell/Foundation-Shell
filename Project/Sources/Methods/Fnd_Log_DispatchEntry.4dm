//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_DispatchEntry
//
// Dispatch local/server files and host records; missing records always produce a fallback.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($entry_o : Object)
Fnd_Log_Init
var $copy_o : Object
var $local_b; $server_b; $record_b : Boolean
$local_b:=($entry_o.destinations%2)=1
$server_b:=($entry_o.destinations%4)>=2
$record_b:=($entry_o.destinations>=4)
If ($local_b)
    $copy_o:=OB Copy($entry_o)
    $copy_o.destinations:=1
    Fnd_Log_QueueEntry($copy_o)
End if
If ($server_b && (Not($local_b) || (Application type=4D Remote mode)))
    $copy_o:=OB Copy($entry_o)
    $copy_o.destinations:=2
    Fnd_Log_ServerEntry($copy_o)
End if
If ($record_b)
    If (Fnd_Log_RecordProblem="")
        $copy_o:=OB Copy($entry_o)
        $copy_o.destinations:=4
        Fnd_Log_ServerEntry($copy_o)
    Else
        Fnd_Log_RecordFailure($entry_o; Fnd_Log_RecordProblem)
    End if
End if
