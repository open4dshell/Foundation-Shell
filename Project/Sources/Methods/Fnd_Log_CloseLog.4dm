//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_CloseLog {(Log Label)}

// Pass the log label to save and close that log
// If you call this without any parameters all the logs will be closed and saved

// Access: Shared

// Parameters: 
//   $inLogLabel_t : Text : The log label (optional)

// Created by Wayne Stewart (2018-08-05)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inLogLabel_t : Text)
Fnd_Log_Control("close"; $inLogLabel_t; Count parameters=0)
If (Application type=4D Remote mode)
	Fnd_Log_ServerControl("close"; $inLogLabel_t; Count parameters=0)
End if 
