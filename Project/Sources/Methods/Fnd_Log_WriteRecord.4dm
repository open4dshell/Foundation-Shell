//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_WriteRecord
//
// Write one host ORDA entity; failed saves preserve the entry in a file.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($entry_o : Object)
var $class_o; $entity_o; $status_o : Object
var $problem_t; $handler_t : Text
$problem_t:=Fnd_Log_RecordProblem
If ($problem_t="")
    $handler_t:=Method called on error
    ON ERR CALL("Fnd_Log_RecordError")
    Fnd.Log.recordError:=False
    $class_o:=ds["Fnd_Log"]
    $entity_o:=$class_o.new()
    $entity_o.logTimestamp:=$entry_o.timestamp
    $entity_o.logLabel:=Substring($entry_o.logLabel; 1; 80)
    $entity_o.logLevel:=$entry_o.logLevel
    $entity_o.destinationMask:=$entry_o.requestedDestinations
    $entity_o.processName:=Substring($entry_o.processName; 1; 255)
    $entity_o.message:=Substring($entry_o.columns[0]; 1; 255)
    $entity_o.renderedLine:=$entry_o.renderedLine
    $status_o:=$entity_o.save()
    ON ERR CALL($handler_t)
    If (Fnd.Log.recordError || ($status_o=Null))
        $problem_t:="The Fnd_Log record could not be saved."
    Else
        If (Not($status_o.success))
            $problem_t:="The Fnd_Log record could not be saved: "+JSON Stringify($status_o)
        End if
    End if
End if
If ($problem_t#"")
    Fnd_Log_RecordFailure($entry_o; $problem_t)
End if
