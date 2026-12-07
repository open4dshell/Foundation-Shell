//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_Broadcast (process name; message)

// Sends the message out to all processes with the specified name.
// The name can contain wildcard characters.

// Access: Shared

// Parameters: 
//   $broadcastName_t : Text : The process name to send to
//   $message_t : Text : The message to send

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($broadcastName_t : Text; $message_t : Text)

var $activity_o; $process_o : Object


// One call lists every process, with the name and origin PROCESS PROPERTIES
//   used to return. 4D's own processes carry a negative type.
$activity_o:=Fnd_Shell_CommandWrapper("Process activity")

For each ($process_o; $activity_o.processes)
	
	If ($process_o.type>0)  // Don't broadcast to 4D created processes.
		
		If ($process_o.name=$broadcastName_t)
			Fnd_Msg_Send($process_o.number; $message_t)
		End if 
		
	End if 
	
End for each 