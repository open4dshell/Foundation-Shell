//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Acknowledge
//
// Test helper: mark preceding worker calls complete; not used during shutdown.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($ack_o : Object)
Use ($ack_o)
    $ack_o.done:=True
End use
