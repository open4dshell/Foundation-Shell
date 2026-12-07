//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Tbl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tbl_Init

// Builds Storage.Fnd.Tbl, the shared table-access map of the Fnd_Tbl routines.
// Method Type:    Protected

// Access: Private

// Created by Wayne Stewart (2023-02-28)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Tbl=Null) || (Not(Bool(Storage.Fnd.Tbl.Initialized))))  // So we only do this once per session.
	Fnd_Gen_RunCooperative("Fnd_Tbl_CreateAccessArray")  // It calls a hook, which may not be thread-safe. Builds Storage.Fnd.Tbl.userCanAccess and sets Initialized
End if 
