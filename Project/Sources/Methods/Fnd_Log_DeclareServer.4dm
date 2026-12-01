//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en","executedOnServer":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_DeclareServer
//
// Allocate a declared dedicated server writer without accepting client paths.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($label_t : Text; $settings_o : Object; $dedicated_b : Boolean)
Fnd_Log_DeclareLog($label_t; ""; ""; $settings_o; $dedicated_b)
