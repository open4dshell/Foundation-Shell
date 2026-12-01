//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_QuitBackgroundProcess

// Ends the message loop background process.
// If there are messages still waiting to be delivered, this process waits until a
//   timeout period is reached so hopefully the messages will get delivered.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $backgroundProcessNumber_i; $timeOut_i : Integer

Fnd_Msg_Init

$backgroundProcessNumber_i:=Process number(Storage.Fnd.Msg.backgroundProcessName)

If ($backgroundProcessNumber_i>0)
	// Wait for it to finish sending any messages it has to send.
	$timeOut_i:=Tickcount+Storage.Fnd.Msg.timeOutTicks
	While ((Process state($backgroundProcessNumber_i)#Paused) & (Tickcount<$timeOut_i))
		DELAY PROCESS(Current process; 5)
	End while 

	Use (Storage.Fnd.Msg)
		Storage.Fnd.Msg.runBackgroundProcess:=False
	End use 
	RESUME PROCESS($backgroundProcessNumber_i)  // In case it's paused.

	// Wait for the loop to quit.
	$timeOut_i:=Tickcount+(60*30)  // 30 seconds.
	While ((Process state($backgroundProcessNumber_i)>0) & (Tickcount<$timeOut_i))
		DELAY PROCESS(Current process; 5)
	End while 

	Use (Storage.Fnd.Msg.messages)
		Storage.Fnd.Msg.messages.clear()  // Whatever was never delivered
	End use 
End if 
