//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Put2 (sequence number group name; number to return)

// Called as a new process from Fnd_SqNo_Put to put a number 
//   back into the sequence number group.

// Access: Private

// Parameters: 
//   $seqNoName : Text : The group name
//   $seqNo : Longint : The number to reuse

// Returns: Nothing

// Created by Dave Batton on Nov 19, 2003
// Modified by Dave Batton on Jan 30, 2004
//   No longer displays an alert on 4D Server if the timeout is reached.
//   Ignores an attempt to return zero to the list.
//   No longer adds duplicate numbers to the reuse list.
// Modified by Dave Batton on May 12, 2005
//   No longer displays an error message if the group name doesn't exist.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Thread-safe
// ----------------------------------------------------

#DECLARE($seqNoName : Text; $seqNo : Integer)

var $element : Integer

Fnd_SqNo_Init  // This runs in its own process (see Fnd_SqNo_Put), which needs its own pointers to the table.

var $table_ptr; $groupNameFld_ptr; $nextNumberFld_ptr; $recycleBinFld_ptr : Pointer
$table_ptr:=Fnd.SqNo.Table_ptr
$groupNameFld_ptr:=Fnd.SqNo.GroupNameFld_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$recycleBinFld_ptr:=Fnd.SqNo.RecycleBinFld_ptr

QUERY($table_ptr->; $groupNameFld_ptr->=$seqNoName)

If (Records in selection($table_ptr->)=1)  // If this is the first time this sequence number name has been used, we must…
	LOAD RECORD($table_ptr->)
	While ((Locked($table_ptr->)) & (Not(Fnd_Gen_QuitNow)))
		DELAY PROCESS(Current process; 30)  // We can afford to wait a long time - we're not in a hurry.
		LOAD RECORD($table_ptr->)
	End while 
	//Else ` DB050512 - Commented out.
	//Fnd_Gen_BugAlert ("Fnd_SqNo_Put2";"Unable to find the \""+$seqNoName+"\" group record.") ` DB050512 - Commented out and moved the End if to the bottom.
	
	
	Case of 
		: (Locked($table_ptr->))
			If (Application type#4D Server)  // DB040130 - Added this test.
				Fnd_Gen_Alert(Fnd_Gen_GetString("Fnd_SqNo"; "CannotPutNumber"; String($seqNo); $seqNoName))
			End if 
			
		: ($seqNo<=0)  // DB040130 - Changed this to less than or equal to zero.
			// This might possibly happen when canceling out of a record for which we were 
			//   not able to get a sequence number.  Just ignore it.
			
		: ($seqNo>=$nextNumberFld_ptr->)
			// This might possibly happen if multiple users or processes are messing with 
			//   sequence numbers.  Just leave without making any modifications.
			
		: ($seqNo=($nextNumberFld_ptr->-1))  // If the number is just one less than the next number…
			$nextNumberFld_ptr->:=$seqNo  //   …just adjust the next number.
			SAVE RECORD($table_ptr->)
			
		Else   // This is a number we need to store in the blob.
			ARRAY LONGINT($aNumbersToReuse; 0)
			BLOB TO VARIABLE($recycleBinFld_ptr->; $aNumbersToReuse)
			$element:=Find in array($aNumbersToReuse; $seqNo)
			If ($element=-1)  // DB040130 - Now we make sure the number's not already in the list.
				$element:=Size of array($aNumbersToReuse)+1
				INSERT IN ARRAY($aNumbersToReuse; $element)
				$aNumbersToReuse{$element}:=$seqNo
				VARIABLE TO BLOB($aNumbersToReuse; $recycleBinFld_ptr->)
				SAVE RECORD($table_ptr->)
			End if 
	End case 
End if 


UNLOAD RECORD($table_ptr->)  // Make sure other users & processes can load the record.
