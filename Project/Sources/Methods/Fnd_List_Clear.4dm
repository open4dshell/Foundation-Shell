//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_Clear

// Clears the Command List elements.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Oct 1, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_List_Init

Fnd.List.Commands:=New collection
Fnd.List.Methods:=New collection
Fnd.List.sortOrder:="none"
