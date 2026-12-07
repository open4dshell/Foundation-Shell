//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_BackgroundProcess

// Runs in a background process that diligently tries to make sure everybody receives their messages.
// Called as a new process from the Fnd_Msg_Send method.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Says when it is about to pause
// ----------------------------------------------------

var $index_i; $state_i; $msgCount_i : Integer
var $message_o : Object

Fnd_Msg_Init

Use (Storage.Fnd.Msg)
	Storage.Fnd.Msg.runBackgroundProcess:=Not(Fnd_Gen_QuitNow)
End use 

Repeat 
	Repeat 
		$msgCount_i:=0  // Keep track of messages that need to be sent.
		Use (Storage.Fnd.Msg.messages)
			For ($index_i; Storage.Fnd.Msg.messages.length-1; 0; -1)  // Backwards, so a removal does not shift what is still to come
				$message_o:=Storage.Fnd.Msg.messages[$index_i]
				$state_i:=Process state($message_o.to)
				If (($state_i>=0) & (Tickcount<$message_o.endTime))
					If (($state_i=Delayed) | ($state_i=Paused))  // If the process is delayed or paused…
						RESUME PROCESS($message_o.to)  // …get it going again.
					End if 
					POST OUTSIDE CALL($message_o.to)  // Tell it to check for messages.
					$msgCount_i:=$msgCount_i+1
				Else 
					Storage.Fnd.Msg.messages.remove($index_i)  // The process is dead or the message has timed out.
				End if 
			End for 
		End use 

		DELAY PROCESS(Current process; 15)  // Give recipients a chance to get the msg.
	Until (($msgCount_i=0) | (Not(Storage.Fnd.Msg.runBackgroundProcess)))

	If (Storage.Fnd.Msg.runBackgroundProcess)
		Use (Storage.Fnd.Msg)
			Storage.Fnd.Msg.idle:=True  // Before the test, so a message added after it is one whose sender sees this; see Fnd_Msg_Send.
		End use 
		If (Storage.Fnd.Msg.messages.length=0)  // If nothing is waiting…
			PAUSE PROCESS(Current process)  // …this process can go to sleep until needed again.
		End if 
		Use (Storage.Fnd.Msg)
			Storage.Fnd.Msg.idle:=False
		End use 
	End if 
Until ((Not(Storage.Fnd.Msg.runBackgroundProcess)) | (Fnd_Gen_QuitNow))
