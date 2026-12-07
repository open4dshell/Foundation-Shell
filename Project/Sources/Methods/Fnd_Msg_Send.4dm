//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_Send (target process; message; {->blob})

// Call this method to send a message to another process.  

// Access: Shared

// Parameters: 
//   $targetProcessNumber_i : Longint : The process to send the message to
//   $textMessage_t : Text : The message to send
//   $pointertoOptionalBlob_ptr : Pointer : A pointer to a blob to send with it (optional)

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - A preemptive process makes sure that the background process has woken
// ----------------------------------------------------

#DECLARE($targetProcessNumber_i : Integer; $textMessage_t : Text; $pointertoOptionalBlob_ptr : Pointer)

var $backgroundProcessNumber_i; $giveUpTime_i : Integer
var $blob_t : Text
var $message_o : Object

Fnd_Msg_Init

$backgroundProcessNumber_i:=Process number(Storage.Fnd.Msg.backgroundProcessName)

// Don't bother sending messages to processes that don't exist, or to the
//   message loop process (that just causes problems).
If (($targetProcessNumber_i>0) & ($targetProcessNumber_i#$backgroundProcessNumber_i))
	
	$blob_t:=""
	If (Count parameters>=3)
		BASE64 ENCODE($pointertoOptionalBlob_ptr->; $blob_t)  // A shared object cannot hold a blob; text it can.
	End if 
	
	$message_o:=New shared object(\
		"from"; Current process; \
		"to"; $targetProcessNumber_i; \
		"text"; $textMessage_t; \
		"blob"; $blob_t; \
		"endTime"; Tickcount+Storage.Fnd.Msg.timeOutTicks)  // When the background process stops trying to deliver it
	Use (Storage.Fnd.Msg.messages)
		Storage.Fnd.Msg.messages.push($message_o)
	End use 
	
	// Wake up the message handling loop.
	If ($backgroundProcessNumber_i>0)
		RESUME PROCESS($backgroundProcessNumber_i)
		
		If (Fnd_Shell_IsPreemptive)
			// It may have been between finding no messages and pausing, where a RESUME PROCESS does nothing.
			$giveUpTime_i:=Tickcount+60  // One second
			While ((Storage.Fnd.Msg.idle) & (Tickcount<$giveUpTime_i))
				DELAY PROCESS(Current process; 1)
				RESUME PROCESS($backgroundProcessNumber_i)
			End while 
		End if 
		
	Else 
		$backgroundProcessNumber_i:=New process("Fnd_Msg_BackgroundProcess"; Fnd_Gen_DefaultStackSize; Storage.Fnd.Msg.backgroundProcessName; *)
	End if 
End if 
