//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_RestoreVisibleColumns ($inVisibleFields_c : Collection)

// Reproduces a saved View Options choice on a fresh process, where
//   Fnd.out.lbox may hold only whatever the host's AddField calls or
//   Fnd_Out_PickOutputColumns already put there. Rebuilds the candidate
//   list, marks every candidate whose fo_field appears in
//   $inVisibleFields_c as visible, and lets Fnd_Out_ApplyViewOptions do the
//   actual write-back (toggle existing columns, AddField any that are
//   missing).

// Called by Fnd_Out_OpenDialog before the listbox is built, so the restored
//   picks are in Fnd.out.lbox.columns in time for the On Load column build.

// Access: Private

// Parameters:
//   $inVisibleFields_c : Collection : fo_field values that should be visible,
//               read back from Fnd_Out_<Table>Default's visibleColumns

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inVisibleFields_c : Collection)

var $candidates_c : Collection
var $candidate_o : Object

$candidates_c:=Fnd_Out_CandidateColumns(Fnd.out.currentTable)

For each ($candidate_o; $candidates_c)
	If ($candidate_o.isHeader#True)
		$candidate_o.fo_visible:=($inVisibleFields_c.indexOf($candidate_o.fo_field)>=0)
	End if
End for each

Fnd_Out_ApplyViewOptions($candidates_c)
