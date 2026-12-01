//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchClear ({run search})

// Empties the search box. Called by the box's clear button, which also shows
//   every record, and by Fnd_Gen_SelectionChanged through EXECUTE METHOD IN
//   SUBFORM, which passes False because the list has already been replaced.
// Runs in the Fnd_Out_Search subform.

// Access: Shared

// Parameters:
//   $runSearch_b : Boolean : Show every record and focus the box (optional, default True)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

#DECLARE($runSearch_b : Boolean)

If (Count parameters=0)
	$runSearch_b:=True
End if

SET TIMER(0)
Fnd.out.searchText:=""
Fnd_Out_SearchShowClear

If ($runSearch_b)
	GOTO OBJECT(*; "input_"+Choose(Is macOS; "mac"; "win"))
	CALL FORM(Current form window; "Fnd_Out_SearchRun"; "")
End if
