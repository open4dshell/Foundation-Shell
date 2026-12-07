//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_UseLog {(Log Label)}

// Pass the log label to use,
// if you omit the label or pass an empty string, the default log will be used
// Shared with hosts. Selection preserves the process enable flag.

// Access: Shared

// Parameters:
//   $inLogLabel_t : Text : The log label; omitted or empty selects the default (optional)


// Created by Wayne Stewart (2018-08-05)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inLogLabel_t : Text)
Fnd_Log_Init
var $log_o : Object
If ((Count parameters=1) && (Length($inLogLabel_t)>0))
	Fnd_Log_DeclareLog($inLogLabel_t)
	$log_o:=Storage.Fnd.Logs[$inLogLabel_t]
	Fnd.Log.logLabel:=$inLogLabel_t
	Fnd.Log.file:=$log_o.fileName
	Fnd.Log.folder:=$log_o.folderPath
	Fnd.Log.settings:=$log_o.settings
	Fnd.Log.dedicated:=Bool($log_o.dedicated)
Else 
	Fnd.Log.logLabel:=""
	Fnd.Log.file:=Storage.Fnd.Log.defaultLog
	Fnd.Log.folder:=Storage.Fnd.Log.logsFolder
	Fnd.Log.settings:=Null
	Fnd.Log.dedicated:=False
End if 
