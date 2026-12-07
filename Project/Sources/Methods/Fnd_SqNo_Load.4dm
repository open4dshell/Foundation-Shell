//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_SqNo_Load

// Offers to create the host's [Fnd_SqNo] table if it is missing, and loads the module's
//   strings. This is the part of Fnd_SqNo_Init that is not thread-safe, so it runs through
//   Fnd_Gen_RunLoader, once per session.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

Fnd_SqNo_InitStorage  // May be running in its own process

If (Fnd_Gen_ConfirmCreateTable("Fnd_SqNo"))  // Only with the developer's agreement
	Fnd_SqNo_CreateTable
End if 

Fnd_SqNo_Localize

Use (Storage.Fnd.SqNo)
	Storage.Fnd.SqNo.Initialized:=True
End use 
