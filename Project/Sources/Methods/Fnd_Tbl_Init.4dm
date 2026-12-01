//%attributes = {"invisible":true,"folder":"Fnd_Tbl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tbl_Init

// Builds Storage.Fnd.Tbl, the shared table-access map of the Fnd_Tbl routines.
// Method Type:    Protected

// Access: Private

// Created by Wayne Stewart (2023-02-28)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Tbl=Null) || (Not(Bool(Storage.Fnd.Tbl.Initialized))))  // So we only do this once per session.
	Fnd_Tbl_CreateAccessArray  // Builds Storage.Fnd.Tbl.userCanAccess and sets Initialized
End if 
