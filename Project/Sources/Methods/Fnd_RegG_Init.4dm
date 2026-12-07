//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_RegG_Init

// Builds Storage.Fnd.RegG, the shared settings of the Fnd_RegG routines.

// Fnd_Reg licenses the host developer's application, not Foundation: it shows the
//   host's demo and registration dialogs and checks the unlock codes the host issues.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Mar 6, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.RegG=Null) || (Not(Bool(Storage.Fnd.RegG.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If ((Storage.Fnd.RegG=Null) || (Not(Bool(Storage.Fnd.RegG.Initialized))))  // Re-tested inside the lock, in case two processes arrive together.
			// Both must match the same settings in Fnd_Reg_Init.
			Storage.Fnd.RegG:=New shared object("defaultFeatureCode"; "APPL"; "unlockCodeFormat"; "####-####-####"; "Initialized"; True)
		End if 
	End use 
End if 
