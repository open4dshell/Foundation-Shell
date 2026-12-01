//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchShowClear

// Shows the search box's clear button only while it holds text. On Windows
//   the magnifier gives its place to the clear button, and returns with it.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

var $hasText_b : Boolean

$hasText_b:=(Length(String(Fnd.out.searchText))>0)

If (Is macOS)
	OBJECT SET VISIBLE(*; "clear_mac"; $hasText_b)
Else 
	OBJECT SET VISIBLE(*; "clear_win"; $hasText_b)
	OBJECT SET VISIBLE(*; "icon_win"; Not($hasText_b))
End if 
