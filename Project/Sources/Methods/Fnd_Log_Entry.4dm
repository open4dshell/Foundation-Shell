//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_Entry
//
// Build an accepted entry without modifying process selection; Null means suppressed.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($columns_c : Collection; $options_o : Object)->$entry_o : Object
Fnd_Log_Init
var $settings_o; $selected_o : Object
var $label_t; $file_t; $folder_t; $line_t; $column_t; $timestamp_t; $levelLabel_t : Text
var $level_i; $threshold_i; $destinations_i : Integer
var $dedicated_b; $write_b : Boolean
$entry_o:=Null
$level_i:=0
If ($options_o=Null)
    $options_o:=New object
End if
If ($options_o.logLevel#Null)
    If ((Value type($options_o.logLevel)=Is real) || (Value type($options_o.logLevel)=Is longint))
        $level_i:=$options_o.logLevel
    End if
End if
If (($level_i#1) && ($level_i#2) && ($level_i#4))
    $level_i:=0
End if
$threshold_i:=Fnd_Log_OverrideLevel
$write_b:=Fnd.Log.Enabled || (($level_i>0) && ($threshold_i>0) && ($level_i>=$threshold_i))
If ($write_b && ($columns_c.length>0))
    $label_t:=Fnd.Log.logLabel
    $file_t:=Fnd.Log.file
    $folder_t:=Fnd.Log.folder
    $settings_o:=Fnd.Log.settings
    $dedicated_b:=Fnd.Log.dedicated
    If ($options_o.logLabel#Null)
        If (Value type($options_o.logLabel)=Is text)
            $label_t:=$options_o.logLabel
            If ($label_t="")
                $file_t:=Storage.Fnd.Log.defaultLog
                $folder_t:=Storage.Fnd.Log.logsFolder
                $settings_o:=Null
                $dedicated_b:=False
            Else
                Fnd_Log_DeclareLog($label_t)
                $selected_o:=Storage.Fnd.Logs[$label_t]
                $file_t:=$selected_o.fileName
                $folder_t:=$selected_o.folderPath
                $settings_o:=$selected_o.settings
                $dedicated_b:=Bool($selected_o.dedicated)
            End if
        End if
    End if
    If ($settings_o=Null)
        $settings_o:=Fnd_Log_Config
    End if
    $destinations_i:=$settings_o.destinations
    If ($options_o.destinations#Null)
        If ((Value type($options_o.destinations)=Is real) || (Value type($options_o.destinations)=Is longint))
            If (($options_o.destinations>=1) && ($options_o.destinations<=7))
                $destinations_i:=Int($options_o.destinations)
            End if
        End if
    End if
    $timestamp_t:=Fnd_Date_LocalTimestamp
    $line_t:=$timestamp_t
    If ($settings_o.includeMachineName)
        $line_t:=$line_t+Storage.Fnd.Log.tab+Current machine
    End if
    Case of
        : ($level_i=1)
            $levelLabel_t:="info"
        : ($level_i=2)
            $levelLabel_t:="warn"
        : ($level_i=4)
            $levelLabel_t:="error"
        Else
            $levelLabel_t:="-"
    End case
    If ($settings_o.includeSeverity)
        $line_t:=$line_t+Storage.Fnd.Log.tab+$levelLabel_t
    End if
    For each ($column_t; $columns_c)
        $column_t:=Replace string($column_t; Storage.Fnd.Log.tab; "\t")
        $column_t:=Replace string($column_t; Storage.Fnd.Log.return; "\r")
        $line_t:=$line_t+Storage.Fnd.Log.tab+$column_t
    End for each
    $entry_o:=New object(Fnd_Log_OptionLabel; $label_t; "file"; $file_t; "folder"; $folder_t; "settings"; OB Copy($settings_o); "dedicated"; $dedicated_b; Fnd_Log_OptionDestinations; $destinations_i; "requestedDestinations"; $destinations_i; Fnd_Log_OptionLevel; $level_i; "timestamp"; $timestamp_t; "processName"; Current process name; "columns"; $columns_c.copy(); "renderedLine"; $line_t+Storage.Fnd.Log.return; Fnd_Log_OptionFlushNow; Bool($options_o.flushNow))
End if
