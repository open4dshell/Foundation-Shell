//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_OfferField ($inPath_t : Text)

// Developer configuration hook: the companion to Fnd_Out_HideField. The
//   first call for a table switches the palette from "offer everything
//   except what's hidden" to "offer only what's explicitly listed" - every
//   path (or wildcard pattern) passed to Fnd_Out_OfferField for that table
//   becomes the only-list a candidate must match to be offered. A column the
//   host's own AddField already defines is unaffected either way.

// Access: Shared

// Parameters:
//   $inPath_t : Text : A field path, or a wildcard pattern using "@"

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inPath_t : Text)

var $config_o : Object

Fnd_Out_Init

If (Fnd.out.currentTable=0)
	Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
End if

$config_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)

If ($config_o.offer.only.indexOf($inPath_t)<0)
	$config_o.offer.only.push($inPath_t)
End if
