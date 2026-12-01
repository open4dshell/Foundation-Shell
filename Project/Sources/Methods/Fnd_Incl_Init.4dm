//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Init

// Prepares the Fnd_Incl module for this process. Every Fnd_Incl method calls it first.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Fnd.Incl=Null)
	Fnd.Incl:=New object  // Module-wide settings. Each list's own state is on its form: Form.Fnd_Incl
End if
