//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_RecordLoaded (->table{; timeout in seconds}) --> Boolean

// Makes sure the current record is not locked.  If it is, it waits a while to see
//   if the record becomes avaialble.
// If no timeout period is specified control is returned immediately if
//   the record is locked.

// Access: Private

// Parameters: 
//   $table_ptr : Pointer : The record's table
//   $inSecondsToWait_i : Longint : Number of seconds to wait if it's locked (optional)

// Returns: 
//   $loaded_b : Boolean : True if the record isn't locked

// Created by Dave Batton on Oct 11, 2003
// Modified by Dave Batton on Jun 16, 2004
//   Localized the Waiting for Record message.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $inSecondsToWait_i : Integer)->$loaded_b : Boolean

var $messageOpened_b : Boolean
var $secondsToWait_i; $giveUpTime_i : Integer


If (Is new record($table_ptr->))
	$loaded_b:=True
	
Else 
	If (Count parameters>1)
		$secondsToWait_i:=$inSecondsToWait_i
	Else 
		$secondsToWait_i:=30
	End if 
	
	LOAD RECORD($table_ptr->)
	
	$messageOpened_b:=False
	$giveUpTime_i:=Tickcount+($secondsToWait_i*60)  // Decide when we'll stop waiting on a locked record. Convert seconds to ticks.
	
	While ((Locked($table_ptr->)) & (Tickcount<$giveUpTime_i))
		$messageOpened_b:=True
		Fnd_Dlg_Message(Fnd_Gen_GetString("Fnd_List"; "WaitingForRecord"))
		LOAD RECORD($table_ptr->)
		DELAY PROCESS(Current process; 10)
	End while 
	
	// We'll only call Fnd_Dlg_MessageClose if we displayed it. This keeps us from messing 
	//   with a message window that was opened before we got here.
	If ($messageOpened_b)
		Fnd_Dlg_MessageClose
	End if 
	
	// If, even after waiting, we still have a locked record, return False.
	If (Locked($table_ptr->))
		$loaded_b:=False
	Else 
		$loaded_b:=True
	End if 
End if 

