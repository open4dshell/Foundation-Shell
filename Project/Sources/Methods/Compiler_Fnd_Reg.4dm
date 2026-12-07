//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_Reg

// Compiler variables related to the Foundation registration routines.
// Called by Fnd_Dlg_Reg.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 16, 2003
// WBS 29 October 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// Process variables of the demo dialog. Fnd_Reg_SetHostVars is a pointer contract that the dialog's
//   Buy Now button feeds with these variables' pointers, and a host's own demo form may feed it its own,
//   so they cannot move to Form properties (nothing can point at one). The pointers are held on Fnd.Reg.
var Fnd_Reg_FeatureName_t; Fnd_Reg_Message1_t; Fnd_Reg_Message2_t; Fnd_Reg_CountDown_t : Text
var Fnd_Reg_OKButton_i; Fnd_Reg_RegisterButton_i; Fnd_Reg_BuyNowButton_i : Integer
