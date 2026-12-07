//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_IsActive --> Boolean

// True when Fnd_Reg is active for this session, that is, the host has a usable
//   [Fnd_Reg] table. Call Fnd_Reg_Init first.
// ```
//   Fnd_Reg_Init
//   If (Fnd_Reg_IsActive)
//   	// work with the [Fnd_Reg] table
//   End if
// ```

// Access: Private

// Parameters: None

// Returns:
//   $active_b : Boolean : True if the host has a usable [Fnd_Reg] table

// Created by Wayne Stewart (Claude) on 2026-10-27
// ----------------------------------------------------

#DECLARE()->$active_b : Boolean

$active_b:=Bool(Storage.Fnd.Reg.active)
