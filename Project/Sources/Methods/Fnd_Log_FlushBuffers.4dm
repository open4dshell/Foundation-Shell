//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_FlushBuffers
//
// Flush all or one physical path, optionally only buffers whose timer expired.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($path_t : Text; $dueOnly_b : Boolean)
Fnd_Log_Init
var $key_t : Text
var $buffer_o : Object
var $keys_c : Collection
$keys_c:=OB Keys(Fnd.Log.buffers)
For each ($key_t; $keys_c)
    $buffer_o:=Fnd.Log.buffers[$key_t]
    If (($path_t="") || ($buffer_o.path=$path_t))
        If (Not($dueOnly_b) || ((Milliseconds-$buffer_o.started)>=($buffer_o.settings.flushInterval*1000)) || (Milliseconds<$buffer_o.started))
            Fnd_Log_WriteBuffer($key_t)
        End if
    End if
End for each

If ($dueOnly_b)
    Use (Storage.Fnd.Log)
        Storage.Fnd.Log.tickPending[Current process name]:=False
    End use
End if
