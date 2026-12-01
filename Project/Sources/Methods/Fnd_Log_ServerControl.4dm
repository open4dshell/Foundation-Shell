//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en","executedOnServer":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_ServerControl
//
// Forward client flush/close requests to server log owners.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($action_t : Text; $label_t : Text; $all_b : Boolean)
Fnd_Log_Control($action_t; $label_t; $all_b)
