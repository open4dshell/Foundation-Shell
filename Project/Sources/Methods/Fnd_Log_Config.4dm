//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en","shared":true}
// ----------------------------------------------------
// Project Method: Fnd_Log_Config
//
// Get/set run defaults. Existing named logs retain their declaration settings.
//
// Access: Shared
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($options_o : Object)->$result_o : Object
Fnd_Log_Init
var $merged_o : Object
var $key_t : Text
If ((Count parameters>0) && ($options_o#Null))
    Use (Storage.Fnd.Log)
        $merged_o:=OB Copy(Storage.Fnd.Log.config)
        For each ($key_t; $options_o)
            $merged_o[$key_t]:=$options_o[$key_t]
        End for each
        Storage.Fnd.Log.config:=OB Copy(Fnd_Log_Settings($merged_o); ck shared; Storage.Fnd.Log)
    End use
End if
$result_o:=OB Copy(Storage.Fnd.Log.config)
