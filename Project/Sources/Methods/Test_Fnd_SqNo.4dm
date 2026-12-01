//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_SqNo

// Unit tests for what Fnd_SqNo can do without the host's [Fnd_SqNo] table:
//   Storage.Fnd.SqNo, the Distributor's mailbox, and the group names. Nothing
//   here calls Fnd_SqNo_Init, which aborts where the table is missing, and
//   Foundation on its own has none; the allocation itself is exercised in a host.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10
// ----------------------------------------------------

var $result_t : Text

Fnd_SqNo_InitStorage

//MARK:- Storage.Fnd.SqNo, the mailbox
Fnd_Test_Assert(Storage.Fnd.SqNo#Null; "Storage.Fnd.SqNo should exist after Fnd_SqNo_InitStorage")
Fnd_Test_Assert(Value type(Storage.Fnd.SqNo.name)=Is text; "the mailbox name should be text")
Fnd_Test_Assert(Value type(Storage.Fnd.SqNo.numbers)=Is collection; "the mailbox numbers should be a collection")
Fnd_Test_Assert(Num(Storage.Fnd.SqNo.timeout)=(15*60); "the timeout should be 15 seconds in ticks but is "+String(Num(Storage.Fnd.SqNo.timeout)))
Fnd_Test_Assert(String(Storage.Fnd.SqNo.semaphore)="Fnd_SqNo_Semaphore"; "the semaphore name should be Fnd_SqNo_Semaphore")
Fnd_Test_Assert(Not(Bool(Storage.Fnd.SqNo.Initialized)) | Fnd_Gen_RunningInHost; "Initialized should stay False where no host table has been checked")

//MARK:- the mailbox survives being written as the Distributor would
Use (Storage.Fnd.SqNo)
	Storage.Fnd.SqNo.numbers:=New collection(7; 8; 9).copy(ck shared; Storage.Fnd.SqNo)
	Storage.Fnd.SqNo.number:=0
End use
Fnd_Test_Assert(Storage.Fnd.SqNo.numbers.length=3; "three numbers should be in the mailbox")
Fnd_Test_Assert(Storage.Fnd.SqNo.numbers[0]=7; "the first number should be 7")
Use (Storage.Fnd.SqNo)
	Storage.Fnd.SqNo.numbers.clear()
	Storage.Fnd.SqNo.number:=-1
End use
Fnd_Test_Assert(Storage.Fnd.SqNo.numbers.length=0; "the mailbox should be empty again")

//MARK:- group names
$result_t:=Fnd_SqNo_TableSeqNoName(->[Fnd_Pref])
Fnd_Test_Assert($result_t=("*Table #"+String(Table(->[Fnd_Pref]))); "a table's group name should be *Table # and its number but is \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_SqNo_TableName(->[Fnd_Pref])="Fnd_Pref"; "Fnd_SqNo_TableName should answer the virtual-structure name")

//MARK:- done
Fnd_Test_End
