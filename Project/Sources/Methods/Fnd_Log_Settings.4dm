//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Settings
//
// Validate a copy of the supported log settings.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($options_o : Object)->$settings_o : Object
// No Init here: used while initializing the logging module.
$settings_o:=New object(Fnd_Log_UseBatch; True; Fnd_Log_FlushInterval; 9; Fnd_Log_FlushEntryLimit; 1000; Fnd_Log_FlushCharLimit; 64000; Fnd_Log_OptionDestinations; 1; Fnd_Log_IncludeSeverity; False; Fnd_Log_IncludeMachineName; False)
var $key_t : Text
var $value_v : Variant
If ($options_o#Null)
    For each ($key_t; $settings_o)
        $value_v:=$options_o[$key_t]
        If ($value_v#Null)
            Case of
                : (($key_t=Fnd_Log_UseBatch) || ($key_t=Fnd_Log_IncludeSeverity) || ($key_t=Fnd_Log_IncludeMachineName))
                    If (Value type($value_v)=Is Boolean)
                        $settings_o[$key_t]:=$value_v
                    End if
                Else
                    If ((Value type($value_v)=Is real) || (Value type($value_v)=Is longint))
                        If (($value_v>=0) && ($value_v<=2147483))
                            $settings_o[$key_t]:=$value_v
                        End if
                    End if
            End case
        End if
    End for each
End if
If (($settings_o.destinations<1) || ($settings_o.destinations>7))
    $settings_o.destinations:=1
End if
$settings_o.destinations:=Int($settings_o.destinations)
$settings_o.flushEntryLimit:=(($settings_o.flushEntryLimit<1) ? 1 : Int($settings_o.flushEntryLimit))
$settings_o.flushCharLimit:=(($settings_o.flushCharLimit<1) ? 1 : Int($settings_o.flushCharLimit))
