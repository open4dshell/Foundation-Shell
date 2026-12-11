//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_RedrawAll

// Redraws the toolbar in every open window that has one, each in its own process,
//   after an appearance setting has changed.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

var $i : Integer
ARRAY LONGINT($windows_ai; 0)

WINDOW LIST($windows_ai)
For ($i; 1; Size of array($windows_ai))
	CALL FORM($windows_ai{$i}; Formula(Fnd_Tlbr_RedrawForm))
End for 
