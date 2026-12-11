//%attributes = {"invisible":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_ShutdownLog ($stage_t : Text {; $start_b : Boolean})

// Adds a stage of a quit to the shutdown log, with a table of the processes running:
//   number, unique ID, name, state and type. The log is a text file in the host's Logs
//   folder, "Fnd_Shell Shutdown (<date and time>).txt", one for each attempt to quit.
//   Pass True to start the log for a new attempt; without a log started, the first call
//   starts one. Does nothing unless Fnd_Shell_ShutdownLogEnable has turned the log on.

// Access: Private

// Parameters:
//   $stage_t : Text : What the quit is doing, or what stopped it
//   $start_b : Boolean : Start a new log? (optional)

// Returns: Nothing

// Created by Wayne Stewart on 2026-11-30
// Wayne Stewart, 2026-12-12 - does nothing unless Fnd_Shell_ShutdownLogEnable turned it on
// ----------------------------------------------------

#DECLARE($stage_t : Text; $start_b : Boolean)

var $entry_t; $name_t; $text_t; $rule_t : Text
var $activity_o; $process_o : Object
var $states_c; $types_c : Collection
var $log_file : 4D.File

Fnd_Shell_InitStorage

If (Bool(Storage.Fnd.Shell.shutdownLogOn))
	If (($start_b) | (String(Storage.Fnd.Shell.shutdownLog)=""))
		$name_t:="Fnd_Shell Shutdown ("+Replace string(Fnd_Date_DateAndTimeToISO(Current date; Current time); ":"; ".")+").txt"
		Use (Storage.Fnd.Shell)
			Storage.Fnd.Shell.shutdownLog:=$name_t
		End use
	End if

	$states_c:=New collection("Executing"; "Delayed"; "Waiting for user event"; "Waiting for input output"; "Waiting for internal flag"; "Paused"; "Hidden modal dialog")
	$types_c:=New collection("None"; "Execute on server process"; "Created from menu command"; "Created from execution dialog"; "Other user process"; "Worker process")  // 4D's own are negative
	$rule_t:=("-"*60)+"\n"

	$entry_t:=Fnd_Date_DateAndTimeToISO(Current date; Current time)+"\t"+$stage_t+"\n"+$rule_t
	$entry_t:=$entry_t+"PID\tUniqID\tName\tState\tType\n"

	$activity_o:=Fnd_Shell_CommandWrapper("Process activity")
	For each ($process_o; $activity_o.processes)
		$entry_t:=$entry_t+String($process_o.number)+"\t"+String($process_o.ID)+"\t"+String($process_o.name)+"\t"
		If (($process_o.state>=0) & ($process_o.state<$states_c.length))
			$entry_t:=$entry_t+$states_c[$process_o.state]
		Else
			$entry_t:=$entry_t+String($process_o.state)
		End if
		If (($process_o.type>=0) & ($process_o.type<$types_c.length))
			$entry_t:=$entry_t+"\t"+$types_c[$process_o.type]+"\n"
		Else
			$entry_t:=$entry_t+"\t4D process ("+String($process_o.type)+")\n"
		End if
	End for each
	$entry_t:=$entry_t+$rule_t+"\n"

	// Straight to the file, not through Fnd_Log: its workers may be what is being shut down
	$log_file:=Folder(Get 4D folder(Logs folder; *); fk platform path).file(Storage.Fnd.Shell.shutdownLog)
	If ($log_file.exists)
		$text_t:=$log_file.getText("UTF-8"; Document unchanged)
	End if
	$log_file.setText($text_t+$entry_t; "UTF-8"; Document unchanged)
End if 
