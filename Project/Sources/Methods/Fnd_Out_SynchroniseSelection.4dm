//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SynchroniseSelection

// Updates the current record selection to match the displayed entity selection,
//   and the "UserSet" set to match the highlighted rows (Form.selectedItems).
//   Foundation calls it whenever the highlight changes, so host code that reads
//   "UserSet" sees the rows the user has highlighted.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 4, 2005
// Mod by Wayne Stewart, (2022-04-21) - Rewrite for ORDA
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Out_Init

If (Form.selectedItems=Null)  // Nothing highlighted yet
	CREATE EMPTY SET(Fnd_Gen_CurrentTable->; "UserSet")
Else
	USE ENTITY SELECTION(Form.selectedItems)
	CREATE SET(Fnd_Gen_CurrentTable->; "UserSet")
End if

USE ENTITY SELECTION(Form.listData)  // Create the selection
