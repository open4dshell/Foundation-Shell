//%attributes = {"invisible":true,"folder":"Fnd_Log","lang":"en","shared":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Log_CreateTable
//
// Explicit interpreted-host-only schema creation; never called by logging. Returns success/created/restartRequired/message.
//
// Access: Shared
//
// Created by Wayne Stewart on 2026-09-12
// ----------------------------------------------------

#DECLARE()->$result_o : Object
var $sql_t; $handler_t : Text
var $table_i; $i : Integer
var $found_b; $keepError_b; $journalFailed_b : Boolean
$result_o:=New object("success"; False; "created"; False; "restartRequired"; False; "message"; "")
If (Is compiled mode(*))
	$result_o.message:="Fnd_Log table creation requires an interpreted host. Nothing was changed."
Else 
	If (Application type=4D Remote mode)
		$result_o.message:="Run Fnd_Log_CreateTable explicitly on the interpreted server or local host."
	Else 
		For ($i; 1; Fnd_Shell_CommandWrapper("Get last table number"))
			If (Is table number valid($i))
				If (Table name($i)="Fnd_Log")
					$found_b:=True
				End if 
			End if 
		End for 
		If ($found_b)
			$result_o.message:=Fnd_Log_RecordProblem
			$result_o.success:=($result_o.message="")
		Else 
			Fnd_Log_Init
			$handler_t:=Method called on error
			ON ERR CALL("Fnd_Log_RecordError")
			Fnd.Log.recordError:=False
			$sql_t:="CREATE TABLE Fnd_Log (ID UUID AUTO_GENERATE PRIMARY KEY, logTimestamp VARCHAR(30), logLabel VARCHAR(80), logLevel INT16, destinationMask INT16, processName VARCHAR(255), message VARCHAR(255), renderedLine VARCHAR)"
			Begin SQL
				EXECUTE IMMEDIATE :$sql_t;
			End SQL
			$result_o.created:=Not(Fnd.Log.recordError)
			If ($result_o.created)
				Begin SQL
					CREATE INDEX Fnd_Log_time ON Fnd_Log (logTimestamp);
					CREATE INDEX Fnd_Log_label ON Fnd_Log (logLabel);
				End SQL
				// SQL CREATE TABLE marks the table prevent_journaling; switch it back on so the host's journal records it.
				//   A failure here leaves the table in place, so it must not turn the result into a failure.
				$keepError_b:=Fnd.Log.recordError
				Fnd.Log.recordError:=False
				$sql_t:="ALTER TABLE Fnd_Log ENABLE LOG"
				Begin SQL
					EXECUTE IMMEDIATE :$sql_t;
				End SQL
				$journalFailed_b:=Fnd.Log.recordError
				Fnd.Log.recordError:=$keepError_b
				$result_o.restartRequired:=True
				$result_o.message:="Fnd_Log table created. Restart/reopen the host before using record logging."
				If ($journalFailed_b)
					$result_o.message:=($result_o.message+" Journaling could not be enabled for it.")
				End if 
			Else 
				$result_o.message:="Fnd_Log table creation failed. Check structure modification permissions."
			End if 
			$result_o.success:=Not(Fnd.Log.recordError)
			ON ERR CALL($handler_t)
		End if 
	End if 
End if 
