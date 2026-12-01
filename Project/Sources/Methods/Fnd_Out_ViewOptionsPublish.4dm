//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsPublish ()

// Sends this list window's candidate columns and current state to the View
//   Options palette, so it retargets onto whichever list is front. Must run
//   in the front list's own process/form context - Fnd.out.currentTable and
//   Fnd_Gen_CurrentTable are per-process, and Storage.Fnd.Out.paletteWindow
//   is where the CALL FORM lands.

// Called by Fnd_Out_ViewOptionsFront when the front list window changes
//   while the palette is already open, and by the palette's own On Load
//   (CALL FORM back into the front list) right after Fnd_Out_ViewOptionsProcess
//   opens it for the first time.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

var $candidates_c : Collection
var $state_o : Object

Fnd_Out_Init

If (Storage.Fnd.Out.paletteWindow#0)

	$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)
	$state_o:=Fnd_Out_ViewOptionsState

	CALL FORM(Storage.Fnd.Out.paletteWindow; "Fnd_Out_ViewOptionsRetarget"; $candidates_c; $state_o)

End if
