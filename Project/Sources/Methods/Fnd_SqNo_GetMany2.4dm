//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_GetMany2 (group name; ->longint array)

// Just like Fnd_SqNo_Get2, but grabs multiple numbers.
// Determines how many numbers to get by the size of the array.
// Assumes element 1 was filled elsewhere, and starts with element 2.

// Access: Private

// Parameters: 
//   $groupName_t : Text : The group name
//   $numbers_ptr : Pointer : A longint array to receive the numbers

// Returns: Nothing

// Created by Dave Batton on Sep 24, 2007
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($groupName_t : Text; $numbers_ptr : Pointer)

var $numbersNeeded_i; $numbersElement_i; $reuseElement_i; $giveUpTime_i; $seqNo_i : Integer


$numbersNeeded_i:=Size of array($numbers_ptr->)

Fnd_SqNo_LoadGroupRecord($groupName_t)

var $table_ptr; $nextNumberFld_ptr; $recycleBinFld_ptr : Pointer
$table_ptr:=Fnd.SqNo.Table_ptr
$nextNumberFld_ptr:=Fnd.SqNo.NextNumberFld_ptr
$recycleBinFld_ptr:=Fnd.SqNo.RecycleBinFld_ptr

If (Not(Locked($table_ptr->)))
	$numbersElement_i:=1  // The next element we need to fill.
	
	// First we'll try to reuse any out-of-sequence numbers from the reuse array.
	ARRAY LONGINT($numbersToReuse_ai; 0)
	BLOB TO VARIABLE($recycleBinFld_ptr->; $numbersToReuse_ai)
	
	If (Size of array($numbersToReuse_ai)>0)  // If there are elements, we'll get some of the numbers from here.
		SORT ARRAY($numbersToReuse_ai; <)  // A decending sort. We gotta loop backwards to delete elements.
		
		$reuseElement_i:=Size of array($numbersToReuse_ai)
		While (($reuseElement_i>0) & ($numbersElement_i<=$numbersNeeded_i))
			$numbers_ptr->{$numbersElement_i}:=$numbersToReuse_ai{$reuseElement_i}
			$numbersElement_i:=$numbersElement_i+1
			DELETE FROM ARRAY($numbersToReuse_ai; $reuseElement_i)
			$reuseElement_i:=$reuseElement_i-1
		End while 
		
		VARIABLE TO BLOB($numbersToReuse_ai; $recycleBinFld_ptr->)  // ...and return the remaining elements to the blob.
	End if 
	
	// Now we'll just generate the rest of the numbers from the next number value.
	If ($numbersElement_i<=$numbersNeeded_i)
		$seqNo_i:=$nextNumberFld_ptr->  // This is where we store the next number to use.
		For ($numbersElement_i; $numbersElement_i; $numbersNeeded_i)
			$numbers_ptr->{$numbersElement_i}:=$seqNo_i
			$seqNo_i:=$seqNo_i+1
		End for 
		$nextNumberFld_ptr->:=$seqNo_i
	End if 
	
	SAVE RECORD($table_ptr->)  // Either way, we need to save the record.
	UNLOAD RECORD($table_ptr->)  // Make sure other users can load the record.
End if 
