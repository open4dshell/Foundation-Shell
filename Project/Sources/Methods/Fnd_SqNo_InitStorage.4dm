//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_InitStorage

// Makes Storage.Fnd.SqNo: the mailbox between Fnd_SqNo_Get / Fnd_SqNo_GetMany and
//   the Fnd_SqNo_Distributor process (name, number, numbers), the semaphore name
//   that serialises the requests, and the timeout. Initialized is set by
//   Fnd_SqNo_Init once the host table has been checked. The properties are added
//   one by one, so an object made by an older Init in the same session is
//   completed rather than trusted. Safe to call where the host has no
//   [Fnd_SqNo] table, unlike Fnd_SqNo_Init.

// Access: Private

// Parameters:
//   None

// Returns:
//   Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// ----------------------------------------------------

Fnd_Init  // Makes Storage.Fnd

If (Storage.Fnd.SqNo=Null)
	Use (Storage.Fnd)
		If (Storage.Fnd.SqNo=Null)  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.SqNo:=New shared object("Initialized"; False)
		End if
	End use
End if

If ((Storage.Fnd.SqNo.name=Null) || (Storage.Fnd.SqNo.numbers=Null) || (Storage.Fnd.SqNo.timeout=Null) || (Storage.Fnd.SqNo.idFields=Null))
	Use (Storage.Fnd.SqNo)
		If (Storage.Fnd.SqNo.name=Null)
			Storage.Fnd.SqNo.name:=""  // The group a number is wanted for; "" when nobody is waiting.
			Storage.Fnd.SqNo.number:=-1  // The protocol: -1 one number please (or the answer is being fetched), -n n numbers please, >=0 the answer, -2 answer received.
		End if
		If (Storage.Fnd.SqNo.numbers=Null)
			Storage.Fnd.SqNo.numbers:=New shared collection  // The answer to a GetMany.
		End if
		If (Storage.Fnd.SqNo.timeout=Null)
			Storage.Fnd.SqNo.timeout:=15*60  // DB060323 - Wait up to 15 seconds for a new sequence number.
			Storage.Fnd.SqNo.semaphore:="Fnd_SqNo_Semaphore"
		End if
		If (Storage.Fnd.SqNo.idFields=Null)
			Storage.Fnd.SqNo.idFields:=New shared object  // See Fnd_SqNo_LoadIDField.
		End if
	End use
End if
