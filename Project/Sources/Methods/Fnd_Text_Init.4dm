//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Text_Init

// Initializes the state used by the text routines. Every Fnd_Text method that
//   reads Storage.Fnd.Text calls it, so it runs often and is safe to repeat.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 27, 2004
// Modified by Dave Batton on Dec 27, 2004
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-07 - Thread-safe: the list loading moved to Fnd_Text_Load
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Not(Bool(Storage.Fnd.Text.Initialized)))  // So we only do this once per session.
	Fnd_Gen_RunLoader("Text")
End if 
