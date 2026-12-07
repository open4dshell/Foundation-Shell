//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Put (sequence number group name; number to return)

// Call this method to return a number to the specified sequence number group.
//   If the number is higher than the current next number, it will be ignored. It will
//   also be ignored if it's already in the list of numbers to reuse, or if the group
//   name doesn't already exist.

// This method always starts a new process to return the sequence number so the
//   calling process doesn't have to wait for it to finish.

// Access: Shared

// Parameters: 
//   $seqNoName : Text : The group name
//   $seqNoName : Longint : The number to reuse

// Returns: Nothing

// Created by Dave Batton on Nov 19, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($seqNoName : Text; $seqNo : Integer)

var $processNumber : Integer


Fnd_SqNo_Init

// Start the SeqNoPut process. Always start a new process. We can have lots of 
//   these running if necessary.  They're small and quite submissive.
$processNumber:=New process("Fnd_SqNo_Put2"; Fnd_Gen_DefaultStackSize; "Fnd_SqNo_Put process"; $seqNoName; $seqNo)