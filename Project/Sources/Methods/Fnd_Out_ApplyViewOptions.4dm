//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ApplyViewOptions ($inCandidates_c : Collection) --> $columns_c : Collection

// Writes a View Options picker's choices back into Fnd.out.lbox.columns:
//   an already-defined column has its fo_visible toggled in place; a
//   candidate that is newly visible and has no existing column is added
//   through Fnd_Out_AddField's object form. A candidate that stays
//   invisible and has no existing column is simply skipped - this method
//   is the only place a column is added on the picker's behalf, and it
//   never invents one that isn't checked.

// Runs headless: it touches only Fnd.out, never Form or a live listbox, so
//   it's exercised directly by Test_Fnd_Out. Fnd_Out_ViewOptionsToListBox is the
//   host-only wrapper that also updates the live listbox objects.

// Access: Private

// Parameters:
//   $inCandidates_c : Collection : Candidates, as built by Fnd_Out_CandidateColumns
//               and then edited by the Fnd_Out_ViewOptions picker

// Returns:
//   $columns_c : Collection : Fnd.out.lbox.columns after the changes

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inCandidates_c : Collection)->$columns_c : Collection

var $candidate_o; $existing_o; $newColumn_o : Object
var $matched_b : Boolean

If (Fnd.out.lbox=Null)
	Fnd.out.lbox:=New object("columns"; New collection)
End if

For each ($candidate_o; $inCandidates_c)

	If ($candidate_o.isHeader#True)

		$matched_b:=False

		For each ($existing_o; Fnd.out.lbox.columns)

			If ($existing_o.fo_field=$candidate_o.fo_field)
				$existing_o.fo_visible:=$candidate_o.fo_visible
				$matched_b:=True
			End if

		End for each

		If (Not($matched_b)) && ($candidate_o.fo_visible)

			$newColumn_o:=New object
			$newColumn_o.fo_field:=$candidate_o.fo_field
			$newColumn_o.fo_title:=$candidate_o.fo_title
			$newColumn_o.fo_type:=$candidate_o.fo_type
			$newColumn_o.fo_visible:=True

			Fnd_Out_AddField($newColumn_o)

		End if

	End if

End for each

$columns_c:=Fnd.out.lbox.columns
