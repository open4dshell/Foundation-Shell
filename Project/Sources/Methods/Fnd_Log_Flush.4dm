//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en","shared":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_Flush
//
// Queue a flush for a label or all logs; returns before writes complete.
//
// Access: Shared
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($label_t : Text)
Fnd_Log_Control("flush"; $label_t; Count parameters=0)
If (Application type=4D Remote mode)
    Fnd_Log_ServerControl("flush"; $label_t; Count parameters=0)
End if
