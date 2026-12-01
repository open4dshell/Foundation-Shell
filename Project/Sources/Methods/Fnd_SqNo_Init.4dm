//%attributes = {"invisible":true,"folder":"Fnd_SqNo","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Init

// Makes Storage.Fnd.SqNo (the Distributor's mailbox, shared by every process),
//   checks the host's [Fnd_SqNo] table once per session, and builds Fnd.SqNo, this
//   process's pointers to it. Aborts where the host has no such table, as before.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 5, 2003
// Modified by Dave Batton on Jan 30, 2004
//   Updated the version number.
//   Removed the unused Fnd_SqNo_Initialized_b references.
// Modified by Dave Batton on May 20, 2004
//   Updated the version number to 4.0.3.
//   Removed the check for the Localization component.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_SqNo_Info method.
// Modified by Dave Batton on Feb 28, 2006
//   Fixed the two calls to Fnd_Gen_ComponentCheck where the component was
//     identifying itself as "Fnd_Reg" instead of "Fnd_SqNo".
//   Added table and field pointer variables so the table can be removed from the component.
//   Increased the semaphore time-out to 15 seconds.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_SqNo_InitStorage

If (Not(Bool(Storage.Fnd.SqNo.Initialized)))  // So we only do this once per session.
	// Modified by: Wayne Stewart (27/02/09)
	If (Fnd_Gen_ConfirmCreateTable("Fnd_SqNo"))  // Only with the developer's agreement
		Fnd_SqNo_CreateTable
	End if

	Fnd_SqNo_Localize

	Use (Storage.Fnd.SqNo)
		Storage.Fnd.SqNo.Initialized:=True
	End use
End if

If (Fnd.SqNo=Null)  // So we only do this once per process.
	Fnd.SqNo:=New object

	// Set up pointers to the structure. The table we use is not installed with the component.
	//   A nil pointer is held as Null on an object.
	Fnd.SqNo.Table_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_SqNo"; "[Fnd_SqNo]")
	Fnd.SqNo.IDFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_SqNo"; "[Fnd_SqNo]ID"; Is longint)
	Fnd.SqNo.GroupNameFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_SqNo"; "[Fnd_SqNo]Group_Name"; Is alpha field; True)
	Fnd.SqNo.NextNumberFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_SqNo"; "[Fnd_SqNo]Next_Number"; Is longint)
	Fnd.SqNo.RecycleBinFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_SqNo"; "[Fnd_SqNo]Recycle_Bin"; Is BLOB)
	Fnd.SqNo.DesignerOnlyFld_ptr:=Fnd_Gen_VerifyStructureItem("Fnd_SqNo"; "[Fnd_SqNo]Designer_Only"; Is boolean; True)
End if
