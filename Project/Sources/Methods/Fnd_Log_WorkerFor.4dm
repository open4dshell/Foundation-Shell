//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Log_WorkerFor
//
// Assign one writer to a canonical file path; first assignment owns aliases.
//
// Access: Private
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE($folder_t : Text; $file_t : Text; $dedicated_b : Boolean)->$worker_t : Text
Fnd_Log_Init
var $path_t; $key_t; $token_t : Text
var $startTimer_b; $startWorker_b : Boolean
var $pid_i : Integer
$path_t:=File(Folder($folder_t; fk platform path).platformPath+Fnd_Log_ResolveFileName($file_t); fk platform path).platformPath
// Fold case conservatively: aliases never create competing writers.
$key_t:=Generate digest(Lowercase($path_t); MD5 digest)
Use (Storage.Fnd.Log)
	If (Storage.Fnd.Log.owners[$key_t]=Null)
		$worker_t:=Fnd_Log_Writer
		If ($dedicated_b)
			$worker_t:="$Fnd_Log_"+$key_t
		End if 
		Storage.Fnd.Log.owners[$key_t]:=$worker_t
	Else 
		$worker_t:=Storage.Fnd.Log.owners[$key_t]
	End if 
	If (Storage.Fnd.Log.workers[$worker_t]#True)
		Storage.Fnd.Log.workers[$worker_t]:=True
		$startWorker_b:=True
	End if 
	If (Not(Storage.Fnd.Log.timerActive) && Not(Storage.Fnd.Log.stopping))
		Storage.Fnd.Log.timerActive:=True
		$token_t:=Generate UUID
		Storage.Fnd.Log.timerToken:=$token_t
		$startTimer_b:=True
	End if 
End use 
If ($startWorker_b)
	Fnd_Shell_ExcludeFromQuit($worker_t)
	CALL WORKER($worker_t; "Fnd_Log_Init")
End if 
If ($startTimer_b)
	Fnd_Shell_ExcludeFromQuit("$Fnd_Log_Timer")
	$pid_i:=New process("Fnd_Log_Timer"; Fnd_Gen_DefaultStackSize; "$Fnd_Log_Timer"; $token_t)
End if 
