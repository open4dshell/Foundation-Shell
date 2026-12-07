//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Get (sequence number group name) --> Number

// Returns the next available sequence number for the specified group. If the group
//   doesn't already exist, it is created and 1 is returned as the first number.

// Access: Shared

// Parameters: 
//   $groupName_t : Text : The group name

// Returns: 
//   $newSeqNo_i : Longint : The next number in the sequence

// Created by Dave Batton on Nov 5, 2003
// Modified by Dave Batton on Jan 29, 2004
//   If this method is running on 4D Server, it now uses a Distributor
//   process with a different name than the ones used by the clients.
// Modified by Dave Batton on May 20, 2004
//   Modified the name of the process created on 4D Server. It was too long.
//   Changed it from "Fnd_SqNo_Distributor svr process" to "Fnd_SqNo_Distributor server".
// Modified by Dave Batton on Sep 24, 2007
//   Changed the $seqNoName_t variable name to $groupName_t.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($groupName_t : Text)->$newSeqNo_i : Integer

var $processNumber_i; $giveUpTime_i : Integer


$newSeqNo_i:=0  // Our default value.

Fnd_SqNo_Init

If (Trigger level>0)
	// If we're in a trigger, get the number directly, not using the Fnd_SqNo_Distributor 
	//   process.
	$newSeqNo_i:=Fnd_SqNo_Get2($groupName_t)
	
Else 
	If (Not(Semaphore(String(Storage.Fnd.SqNo.semaphore); 300)))  // Wait up to 5 seconds.
		
		Use (Storage.Fnd.SqNo)
			Storage.Fnd.SqNo.number:=-1
			Storage.Fnd.SqNo.name:=$groupName_t  // Set last: the Distributor acts on the name.
		End use 
		
		// Start the Fnd_SqNo_Distributor process if it's not already running.
		// DB040129 - We must use a different name if we're running this code on
		//   4D Server, since all of the clients that are logged in will have a matching 
		//   process running on 4D Server named "Fnd_SqNo_Distributor process".  By 
		//   using a different name for the server, we won't get confused by these others.
		If (Application type=4D Server)
			$processNumber_i:=New process("Fnd_SqNo_Distributor"; Fnd_Gen_DefaultStackSize; "Fnd_SqNo_Distributor server"; *)  // DB040520
		Else 
			$processNumber_i:=New process("Fnd_SqNo_Distributor"; Fnd_Gen_DefaultStackSize; "Fnd_SqNo_Distributor process"; *)
		End if 
		
		If ($processNumber_i=0)
			Fnd_Gen_BugAlert(Current method name; "Unable to start the sequence number distributor process.")
			
		Else 
			// Now wait for the Fnd_SqNo_Distributor process to answer in Storage.Fnd.SqNo.number
			$giveUpTime_i:=Tickcount+Num(Storage.Fnd.SqNo.timeout)
			Repeat 
				// If it's already running, it may be paused. Wake it. Every time round, because
				//   when this process is preemptive, the Distributor may pause just after this.
				RESUME PROCESS($processNumber_i)
				DELAY PROCESS(Current process; 1)  // We're in a hurry. Don't wait long.
			Until ((Num(Storage.Fnd.SqNo.number)>=0) | (Tickcount>$giveUpTime_i))
			
			// Get the new sequence number.
			$newSeqNo_i:=Num(Storage.Fnd.SqNo.number)
			
			// Tell the SeqNoDistributor process we're done with it - we have our value.
			Use (Storage.Fnd.SqNo)
				Storage.Fnd.SqNo.number:=-2
			End use 
			
			// Wait for confirmation that the SeqNoDistributor process got our message before 
			//   releasing the semaphore.
			$giveUpTime_i:=Tickcount+Num(Storage.Fnd.SqNo.timeout)
			While ((Num(Storage.Fnd.SqNo.number)#-1) & (Tickcount<$giveUpTime_i))
				DELAY PROCESS(Current process; 1)
			End while 
		End if 
		
		CLEAR SEMAPHORE(String(Storage.Fnd.SqNo.semaphore))
		
		// We might have a value of -1 if the SeqNoDistributor process never replied.  
		//   Just change it to 0 to be consistent.
		If ($newSeqNo_i<0)
			$newSeqNo_i:=0
		End if 
	End if 
	
End if 
