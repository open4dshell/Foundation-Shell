//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ApplyOfferRules ($inCandidates_c : Collection; $inDevConfig_o : Object; $inExistingFields_c : Collection) --> $candidates_c : Collection

// Marks each real-attribute candidate (from Fnd_Out_CandidateColumns's own
//   walk, never a header row or a folded-in column) with offered:Boolean
//   according to the developer's hide/only rules ($inDevConfig_o.offer),
//   using 4D's own wildcard-aware "=" so an "@" pattern such as
//   "@.Password" matches. A candidate already on Fnd.out.lbox.columns
//   ($inExistingFields_c) is always kept and offered - the rules only ever
//   limit what a user may newly add.

// A non-offered candidate is dropped from the result outright when the host
//   is compiled (Is compiled mode(*)); when the host is running interpreted
//   (developer mode) it is kept with offered:False, so the palette can show
//   it with its developer-only "offer" checkbox.

// Access: Private

// Parameters:
//   $inCandidates_c : Collection : Real-attribute candidates for one block
//   $inDevConfig_o : Object : offer:{hide; only}, as built by Fnd_Out_DevConfigForTable
//   $inExistingFields_c : Collection : fo_field values already on Fnd.out.lbox.columns

// Returns:
//   $candidates_c : Collection : The same candidates, offered ones marked,
//               non-offered ones dropped unless the host is interpreted

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inCandidates_c : Collection; $inDevConfig_o : Object; $inExistingFields_c : Collection)->$candidates_c : Collection

var $candidate_o : Object
var $hidden_b; $offered_b; $alreadyListed_b : Boolean
var $pattern_t : Text

$candidates_c:=New collection

For each ($candidate_o; $inCandidates_c)

	$alreadyListed_b:=($inExistingFields_c.indexOf($candidate_o.fo_field)>=0)

	If ($alreadyListed_b)

		$candidate_o.offered:=True
		$candidates_c.push($candidate_o)

	Else

		$hidden_b:=False
		For each ($pattern_t; $inDevConfig_o.offer.hide)
			If ($candidate_o.fo_field=$pattern_t)
				$hidden_b:=True
			End if
		End for each

		$offered_b:=True
		If ($inDevConfig_o.offer.only.length>0)
			$offered_b:=False
			For each ($pattern_t; $inDevConfig_o.offer.only)
				If ($candidate_o.fo_field=$pattern_t)
					$offered_b:=True
				End if
			End for each
		End if

		$candidate_o.offered:=(Not($hidden_b) && $offered_b)

		If ($candidate_o.offered) | (Not(Is compiled mode(*)))
			$candidates_c.push($candidate_o)
		End if

	End if

End for each
