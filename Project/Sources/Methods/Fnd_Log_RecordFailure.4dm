//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_RecordFailure
//
// Preserve failed record entries centrally and alert only in an interpreted host.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($entry_o : Object; $problem_t : Text)
Fnd_Log_Init
var $fallback_o; $savedSettings_o : Object
var $savedEnabled_b : Boolean
$fallback_o:=OB Copy($entry_o)
$fallback_o.logLabel:=""
$fallback_o.destinations:=2
$fallback_o.dedicated:=False
$fallback_o.flushNow:=True
$fallback_o.internalFallback:=True
$fallback_o.renderedLine:=$entry_o.renderedLine+Fnd_Date_LocalTimestamp+Storage.Fnd.Log.tab+"Logging record fallback: "+$problem_t+Storage.Fnd.Log.return
Fnd_Log_ServerEntry($fallback_o)
If (Not(Is compiled mode(*)))
    // BugAlert logs too. Suppress that duplicate call; the explicit file fallback
    // above already retains its diagnostic and cannot dispatch back to records.
    $savedEnabled_b:=Fnd.Log.Enabled
    $savedSettings_o:=Fnd.Log.settings
    Fnd.Log.Enabled:=False
    Fnd_Gen_BugAlert("Fnd_Log_AddEntry"; $problem_t)
    Fnd.Log.Enabled:=$savedEnabled_b
    Fnd.Log.settings:=$savedSettings_o
End if
