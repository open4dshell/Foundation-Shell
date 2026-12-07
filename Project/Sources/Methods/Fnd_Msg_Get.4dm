//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_Get ({->blob}) --> Text

// Gets the next message queued up for the current process.

// Access: Shared

// Parameters: 
//   $inBlob_ptr : Pointer : For receiving an optional blob (optional)

// Returns: 
//   $messageText_t : Text : The message

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inBlob_ptr : Pointer)->$messageText_t : Text

var $index_i : Integer
var $message_o : Object

Fnd_Msg_Init

$messageText_t:=""  // In case no message is found.

Use (Storage.Fnd.Msg.messages)
	$index_i:=Storage.Fnd.Msg.messages.findIndex(Formula($1.value.to=$2); Current process)  // The oldest message for this process
	If ($index_i>=0)
		$message_o:=Storage.Fnd.Msg.messages[$index_i]
		Storage.Fnd.Msg.messages.remove($index_i)
	End if 
End use 

If ($message_o#Null)
	$messageText_t:=$message_o.text
	If (Count parameters>=1)  // If a pointer to a blob was passed, return the blob (if any).
		If ($message_o.blob#"")
			BASE64 DECODE($message_o.blob; $inBlob_ptr->)
		Else 
			SET BLOB SIZE($inBlob_ptr->; 0)
		End if 
	End if 
End if 
