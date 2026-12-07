//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en","shared":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_OverrideLevel
//
// Get/set threshold: None -1 disables, Inherit -2 restores application default; optional True sets application scope.
//
// Access: Shared
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($level_i : Integer; $applicationWide_b : Boolean)->$result_i : Integer
Fnd_Log_Init
var $global_b; $valid_b : Boolean
$global_b:=(Count parameters>=2) && $applicationWide_b
If (Count parameters>=1)
    $valid_b:=($level_i=-2) || ($level_i=-1) || ($level_i=1) || ($level_i=2) || ($level_i=4)
    If ($valid_b)
        If ($global_b)
            Use (Storage.Fnd.Log)
                Storage.Fnd.Log.overrideLevel:=(($level_i=-2) ? -1 : $level_i)
            End use
        Else
            Fnd.Log.overrideLevel:=$level_i
        End if
    End if
End if
$result_i:=Storage.Fnd.Log.overrideLevel
If (Not($global_b) && (Fnd.Log.overrideLevel#-2))
    $result_i:=Fnd.Log.overrideLevel
End if
