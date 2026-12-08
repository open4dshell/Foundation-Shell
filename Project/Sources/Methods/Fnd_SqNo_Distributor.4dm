//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Distributor

// Launched as a new process from Fnd_SqNo_Get to get sequence numbers.
//   Sequence numbers must be gotten from a new process for any process
//   currently in a transaction.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 5, 2003
// Modified by Dave Batton on Sep 27, 2007
//   Added support for the new Fnd_SqNo_GetMany command.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $giveUpTime_i; $number_i : Integer
var $name_t : Text
var $numbers_c : Collection

ARRAY LONGINT($numbers_ai; 0)

Fnd_SqNo_Init  // Not just the Storage: this process needs its own pointers to the table.

Repeat
	$name_t:=String(Storage.Fnd.SqNo.name)

	If ($name_t#"")
		$number_i:=Num(Storage.Fnd.SqNo.number)
		$numbers_c:=New collection

		If ($number_i=-1)
			$number_i:=Fnd_SqNo_Get2($name_t)
		Else
			ARRAY LONGINT($numbers_ai; Abs($number_i))
			Fnd_SqNo_GetMany2($name_t; ->$numbers_ai)
			ARRAY TO COLLECTION($numbers_c; $numbers_ai)
			$number_i:=0
		End if

		Use (Storage.Fnd.SqNo)
			Storage.Fnd.SqNo.numbers:=$numbers_c.copy(ck shared; Storage.Fnd.SqNo)
			Storage.Fnd.SqNo.number:=$number_i  // The answer; Fnd_SqNo_Get is waiting for a value of 0 or more.
			Storage.Fnd.SqNo.name:=""
		End use

		// Now wait here until we receive a message that the Fnd_SqNo_Get method has got the
		//   new number.  But we still will timeout in case something goes wrong.
		$giveUpTime_i:=Tickcount+Num(Storage.Fnd.SqNo.timeout)
		While ((Num(Storage.Fnd.SqNo.number)#-2) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 1)
		End while

		// Send a message back to Fnd_SqNo_Get to let it know it can release the semaphore.
		Use (Storage.Fnd.SqNo)
			Storage.Fnd.SqNo.number:=-1
		End use
	End if

	PAUSE PROCESS(Current process)  // Go to sleep until somebody needs us again.
Until (Fnd_Gen_QuitNow)
