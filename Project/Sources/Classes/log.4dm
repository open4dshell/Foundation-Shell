/* log
 Created by WBS, 2026-09-12 (FND-26)
 Logging access for hosts: cs.fnd.log.new(). No shared singleton syntax.
 Status: a first step, not a complete API. This class covers part of the
 Fnd_Log module and shows the direction Foundation's code is taking; the
 Fnd_Log_ methods remain the complete, supported interface, and more
 functions will follow in later releases.
 Delegates to methods; enabled/selection remain in the calling process.
 A future 21 singleton can use the same functions without sharing process state.
*/
Class constructor

Function enable($enabled_b : Boolean)->$result_b : Boolean
    // Read or set the current process enable flag.
    If (Count parameters=0)
        $result_b:=Fnd_Log_Enable
    Else
        $result_b:=Fnd_Log_Enable($enabled_b)
    End if

Function config($options_o : Object)->$result_o : Object
    // Read or update application defaults; declared logs keep their settings.
    $result_o:=Fnd_Log_Config($options_o)

Function declareLog($label_t : Text; $file_t : Text; $folder_t : Text; $options_o : Object; $dedicated_b : Boolean)
    // Declare once; optional dedicated writer defaults to False.
    Fnd_Log_DeclareLog($label_t; $file_t; $folder_t; $options_o; $dedicated_b)

Function useLog($label_t : Text)
    // Empty/omitted selects default; does not alter enable state.
    Fnd_Log_UseLog($label_t)

Function label()->$result_t : Text
    // Current process log label.
    $result_t:=Fnd_Log_Label

Function overrideLevel($level_i : Integer; $application_b : Boolean)->$result_i : Integer
    // No arguments reads effective threshold. Optional True sets application scope.
    If (Count parameters=0)
        $result_i:=Fnd_Log_OverrideLevel
    Else
        $result_i:=Fnd_Log_OverrideLevel($level_i; $application_b)
    End if

Function addEntry($message_v : Variant; $options_o : Object)
    // Text or a collection of text columns, plus optional entry metadata.
    var $columns_c : Collection
    var $entry_o : Object
    If (Value type($message_v)=Is collection)
        $columns_c:=$message_v
    Else
        $columns_c:=New collection($message_v)
    End if
    $entry_o:=Fnd_Log_Entry($columns_c; $options_o)
    If ($entry_o#Null)
        Fnd_Log_DispatchEntry($entry_o)
    End if

Function flush($label_t : Text)
    // Queue a flush; no completion acknowledgement.
    If (Count parameters=0)
        Fnd_Log_Flush
    Else
        Fnd_Log_Flush($label_t)
    End if

Function closeLog($label_t : Text)
    // Flush and close a label, or all logs when omitted.
    If (Count parameters=0)
        Fnd_Log_CloseLog
    Else
        Fnd_Log_CloseLog($label_t)
    End if

Function createTable()->$result_o : Object
    // Explicit only; interpreted host required. Inspect restartRequired.
    $result_o:=Fnd_Log_CreateTable

Function shutdown()
    // Call after producers finish, outside a logger worker.
    Fnd_Log_Shutdown

Function extension($value_t : Text)->$result_t : Text
    // Omit to read; pass text to update through Fnd_Log_Extension.
    If (Count parameters=0)
        $result_t:=Fnd_Log_Extension
    Else
        $result_t:=Fnd_Log_Extension($value_t)
    End if

Function fileName($value_t : Text)->$result_t : Text
    // Omit to read; pass text to update through Fnd_Log_FileName.
    If (Count parameters=0)
        $result_t:=Fnd_Log_FileName
    Else
        $result_t:=Fnd_Log_FileName($value_t)
    End if

Function path($value_t : Text)->$result_t : Text
    // Omit to read; pass text to update through Fnd_Log_Path.
    If (Count parameters=0)
        $result_t:=Fnd_Log_Path
    Else
        $result_t:=Fnd_Log_Path($value_t)
    End if

Function maximumSize($bytes_i : Integer)->$result_i : Integer
    // Get/set rollover size; zero disables rollover.
    If (Count parameters=0)
        $result_i:=Fnd_Log_MaximumSize
    Else
        $result_i:=Fnd_Log_MaximumSize($bytes_i)
    End if

Function info($request_t : Text)->$result_t : Text
    // Existing module name/version/logging query API.
    $result_t:=Fnd_Log_Info($request_t)
