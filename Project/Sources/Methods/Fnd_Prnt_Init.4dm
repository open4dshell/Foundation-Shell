//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Prnt","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Prnt_Init

// Initialises the Fnd_Prnt routines. The module keeps no state of its own; this calls Fnd_Init so the pattern holds.
// Designed to be called at the beginning of any Protected routines to make sure
//   the necessary variables are initialized.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 5, 2004
// Modified by Dave Batton on Jun 16, 2004
//   Updated the version number to version 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Prnt_Info method.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method
