//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_TintUpdate

// Shows the strip tint the developer chose. Does nothing on the classic toolbar,
//   which has no tint objects.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-12-09)
// ----------------------------------------------------

var $name_t; $strip_t : Text

$strip_t:=Fnd_Tlbr_Appearance("Strip")

For each ($name_t; New collection("Auto"; "Lighter"; "Darker"))
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_Tint_"+$name_t; $name_t=$strip_t)
	// A piece of its own, because a resized picture slides to its new size on recent versions of macOS.
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_InfoTint_"+$name_t; ($name_t=$strip_t) & (Fnd.Tlbr.Status_t#""))
End for each 
