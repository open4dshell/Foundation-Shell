//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_AutoConfigure

// Automatically determines the contents of the Navigation Palette.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 16, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $button_i : Integer

ARRAY POINTER($tablePtrs_aptr; 0)

Fnd_VS_GetTables(->$tablePtrs_aptr)

For ($button_i; 1; Size of array($tablePtrs_aptr))
	Fnd_Nav_AddButtonTable($tablePtrs_aptr{$button_i})
End for
