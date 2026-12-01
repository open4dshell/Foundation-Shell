//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsRetarget ($inCandidates_c : Collection; $inState_o : Object)

// Runs in the View Options palette's own form context, reached via CALL FORM
//   from Fnd_Out_ViewOptionsPublish (the front list's process). Replaces
//   Form.candidates and Form.state with what the front list just sent, and
//   retitles the window so it's clear which table the palette now serves.
//   Ends by calling Fnd_Out_ViewOptionsRedraw, which turns the new
//   candidates/state into the Layout/Display popups and the Show Columns
//   list - both inputs changed wholesale, so nothing short of a full rebuild
//   is correct here.

// Access: Private

// Parameters:
//   $inCandidates_c : Collection : Candidates, as built by Fnd_Out_CandidateColumns
//   $inState_o : Object : tableName, layout, edited, textSize, rowHeight, visibleColumns

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inCandidates_c : Collection; $inState_o : Object)

var $title_t : Text

Form.candidates:=$inCandidates_c
Form.state:=$inState_o

$title_t:=$inState_o.tableName  // The table name alone - the palette is recognisable without a prefix
If (Form.variant="json")
	$title_t:=$title_t+" [JSON]"
End if
SET WINDOW TITLE($title_t)

Fnd_Out_ViewOptionsRedraw
