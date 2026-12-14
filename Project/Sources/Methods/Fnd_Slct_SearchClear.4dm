//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SearchClear

// The Select window's clear button: empties the search box, shows every row
//   again and puts the focus back in the box.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

Form.search:=""
Fnd_Slct_SearchRun("")
GOTO OBJECT(*; "Fnd_Slct_SearchInput_"+Choose(Is macOS; "mac"; "win"))
