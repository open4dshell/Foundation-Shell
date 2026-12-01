//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Compiler_Fnd_IO2

// Compiler variables related to the Foundation Dialog routines.
// Called by Fnd_IO_Init.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on August 20, 2003
// [1] Added by: John Craig (12/14/09)
// Modified by: Walt Nelson (3/1/10) per DGN
// WBS 29 October 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// Process variables that stay: Fnd_IO_RecordEdited passes them to another process with
//   VARIABLE TO VARIABLE, and an object member cannot be the target of that command.
var Fnd_IO_AddTableNumber_i : Integer
var Fnd_IO_AddRecordNumber_i : Integer
