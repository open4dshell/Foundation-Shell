//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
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
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe
// ----------------------------------------------------

var $backgroundProcessNumber_i; $timeOut_i : Integer

Fnd_Msg_Init

$backgroundProcessNumber_i:=Process number(Storage.Fnd.Msg.backgroundProcessName)

If ($backgroundProcessNumber_i>0)
	// Wait for it to finish sending any messages it has to send.
	$timeOut_i:=Tickcount+Storage.Fnd.Msg.timeOutTicks
	While ((Not(Storage.Fnd.Msg.idle)) & (Process number(Storage.Fnd.Msg.backgroundProcessName)=$backgroundProcessNumber_i) & (Tickcount<$timeOut_i))
		DELAY PROCESS(Current process; 5)
	End while 

	Use (Storage.Fnd.Msg)
		Storage.Fnd.Msg.runBackgroundProcess:=False
	End use 

	// Wait for the loop to quit.
	$timeOut_i:=Tickcount+(60*30)  // 30 seconds.
	While ((Process number(Storage.Fnd.Msg.backgroundProcessName)=$backgroundProcessNumber_i) & (Tickcount<$timeOut_i))
		// Every time round, because when this process is preemptive, the loop may pause just after this.
		RESUME PROCESS($backgroundProcessNumber_i)
		DELAY PROCESS(Current process; 5)
	End while 

	Use (Storage.Fnd.Msg.messages)
		Storage.Fnd.Msg.messages.clear()  // Whatever was never delivered
	End use 
End if 
