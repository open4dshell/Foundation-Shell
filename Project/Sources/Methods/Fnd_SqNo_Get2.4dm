//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Get2 (group name) --> Number

// Called by Fnd_SqNo_Get2 to get a sequence number.

// Access: Private

// Parameters: 
//   $groupName_t : Text : The group name

// Returns: 
//   $seqNo_i : Longint : The next number in the sequence

// Created by Dave Batton on Nov 5, 2003
// Modified by Dave Batton on Jan 30, 2004
//   Fixed the sort order of the reuse array so it returns the smallest number first.
// Modified by Dave Batton on Mar 23, 2006
//   This routine now references tables and fields using pointers.
// Modified by Dave Batton on Sep 24, 2007
//   Moved some code from this method to the new Fnd_SqNo_LoadGroupRecord method.
//   Reamed $aNumbersToReuse to $numbersToReuse_ai.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($groupName_t : Text)->$seqNo_i : Integer

$seqNo_i:=0

Fnd_SqNo_LoadGroupRecord($groupName_t)

var $table_ptr; $nextNumberFld_ptr; $recycleBinFld_ptr : Pointer
$table_ptr:=Fnd.SqNo.Table_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$recycleBinFld_ptr:=Fnd.SqNo.RecycleBinFld_ptr

If (Not(Locked($table_ptr->)))
	ARRAY LONGINT($numbersToReuse_ai; 0)
	BLOB TO VARIABLE($recycleBinFld_ptr->; $numbersToReuse_ai)
	If (Size of array($numbersToReuse_ai)>0)  // If there are elements, we'll get the number from here.
		SORT ARRAY($numbersToReuse_ai; >)  //DB040130 - Changed the sort direction.
		$seqNo_i:=$numbersToReuse_ai{1}  // Return the smallest number first.
		DELETE FROM ARRAY($numbersToReuse_ai; 1)  // Delete this element...
		VARIABLE TO BLOB($numbersToReuse_ai; $recycleBinFld_ptr->)  // ...and return the remaining elements to the blob.
	Else   // No numbers to reuse available.
		$seqNo_i:=$nextNumberFld_ptr->  // This is where we store the next number to use.
		$nextNumberFld_ptr->:=$seqNo_i+1  // …and increment it.
	End if 
	SAVE RECORD($table_ptr->)  // Either way, we need to save the record.
	UNLOAD RECORD($table_ptr->)  // Make sure other users can load the record.
End if 
