//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_TintUpdate

// Shows the background tint the developer chose. Does nothing on the classic toolbar,
//   which has no tint objects.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) (2026-12-09)
// ----------------------------------------------------

var $name_t; $background_t : Text

$background_t:=Fnd_Tlbr_Appearance(Fnd_Tlbr_Background)

For each ($name_t; New collection("Auto"; "Lighter"; "Darker"))
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_Tint_"+$name_t; $name_t=$background_t)
	// A piece of its own, because a resized picture slides to its new size on recent versions of macOS.
	OBJECT SET VISIBLE(*; "Fnd_Tlbr_InfoTint_"+$name_t; ($name_t=$background_t) & (Fnd.Tlbr.Status_t#""))
End for each 
