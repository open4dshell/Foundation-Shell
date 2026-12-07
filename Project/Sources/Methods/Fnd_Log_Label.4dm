//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en","shared":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_Label
//
// Return the current process log label; empty means an unnamed/default target.
//
// Access: Shared
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE()->$label_t : Text
Fnd_Log_Init
$label_t:=Fnd.Log.logLabel
