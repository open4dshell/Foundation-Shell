//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_GetMany (group name; how many; ->longint array)

// Returns multiple sequence numbers for the specified group. If the group
//   doesn't already exist, it is created.

// Access: Shared

// Parameters: 
//   $groupName_t : Text : The group name
//   $count_i : Longint : The number of numbers to return
//   $numbers_ptr : Pointer : A longint array to receive the numbers

// Returns: Nothing

// Created by Dave Batton on Sep 24, 2007
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($groupName_t : Text; $count_i : Integer; $numbers_ptr : Pointer)

var $processNumber_i; $giveUpTime_i : Integer


ARRAY LONGINT($numbers_ptr->; 0)  // Clear any existing crap from the array.
ARRAY LONGINT($numbers_ptr->; $count_i)  // Resize the array.

Fnd_SqNo_Init

If (Trigger level>0)
	// If we're in a trigger, get the numbers directly, not using the Fnd_SqNo_Distributor process.
	Fnd_SqNo_GetMany2($groupName_t; $numbers_ptr)
	
Else 
	If (Not(Semaphore(String(Storage.Fnd.SqNo.semaphore); 300)))  // Wait up to 5 seconds.
		
		Use (Storage.Fnd.SqNo)
			Storage.Fnd.SqNo.number:=0-$count_i  // This tells the distributor to get many numbers.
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
			
			// Get the new sequence numbers.
			COLLECTION TO ARRAY(Storage.Fnd.SqNo.numbers; $numbers_ptr->)
			Use (Storage.Fnd.SqNo)
				Storage.Fnd.SqNo.numbers.clear()
			End use 
			
			// Tell the SeqNoDistributor process we're done with it - we have our values.
			Use (Storage.Fnd.SqNo)
				Storage.Fnd.SqNo.number:=-2
			End use 
			
			// Wait for confirmation that the Fnd_SqNo_Distributor process got our message before 
			//   releasing the semaphore.
			$giveUpTime_i:=Tickcount+Num(Storage.Fnd.SqNo.timeout)
			While ((Num(Storage.Fnd.SqNo.number)#-1) & (Tickcount<$giveUpTime_i))
				DELAY PROCESS(Current process; 1)
			End while 
		End if 
		
		CLEAR SEMAPHORE(String(Storage.Fnd.SqNo.semaphore))
	End if 
	
End if 
