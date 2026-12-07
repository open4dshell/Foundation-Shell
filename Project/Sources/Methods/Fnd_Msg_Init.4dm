//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Msg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Msg_Init

// Builds Storage.Fnd.Msg, the shared message queue and settings of the Fnd_Msg routines.
//   the interprocess messaging routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 27, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Added idle, for Fnd_Msg_Send
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Msg=Null) || (Not(Bool(Storage.Fnd.Msg.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If ((Storage.Fnd.Msg=Null) || (Not(Bool(Storage.Fnd.Msg.Initialized))))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Msg:=New shared object(\
				"backgroundProcessName"; "$Fnd_Msg_BackgroundProcess"; \
				"paramDelimiter"; " *|* "; \
				"timeOutTicks"; 30*60; \
				"idle"; False; \
				"runBackgroundProcess"; False)  // 30 second time-out; the flag keeps Fnd_Msg_BackgroundProcess looping
			// The queue is added in a second Use: a shared collection created inside a shared object literal fails on 20.x.
			// Each message is {from; to; text; blob; endTime}; a message leaves the queue when it is read or when it times out.
			Use (Storage.Fnd.Msg)
				Storage.Fnd.Msg.messages:=New shared collection
				Storage.Fnd.Msg.Initialized:=True  // Last, so nobody sees a half-built queue.
			End use 
		End if 
	End use 
End if 
