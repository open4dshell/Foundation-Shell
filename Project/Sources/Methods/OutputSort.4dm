//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_3","lang":"en"}
// ----------------------------------------------------
// Project Method: OutputSort (column; ->field)

// Part of the Foundation Compatibility component.

// Access: Shared

// Parameters: 
//   $column_i : Longint : The column number
//   $fieldSort_ptr : Pointer : The field to sort

// Returns: Nothing

// Created by Dave Batton on Mar 10, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($column_i : Integer; $fieldSort_ptr : Pointer)

If (Macintosh option down)
	ORDER BY(Fnd_Gen_CurrentTable->; $fieldSort_ptr->; <)
Else 
	ORDER BY(Fnd_Gen_CurrentTable->; $fieldSort_ptr->; >)
End if 

OBJECT SET FONT STYLE(*; "Title@"; Plain)  // Remove the underline from all column titles.
OBJECT SET FONT STYLE(*; "Title"+String($column_i); Underline)