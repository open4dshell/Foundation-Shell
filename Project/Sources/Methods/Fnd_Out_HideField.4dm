//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_HideField ($inPath_t : Text)

// Developer configuration hook: marks a field path (own-table or one level
//   through a relation, e.g. "contact.Notes") so the View Options palette
//   never offers it as a candidate column. Wildcards ("@") are honoured, e.g.
//   "@.Password" hides that field on every relation. A column the host's own
//   AddField already defines is unaffected - offer rules never touch a
//   column that's already on the list.

// Call from wherever the host configures Fnd_Out for a table (alongside
//   Fnd_Out_AddField calls). Mutates the in-memory developer configuration
//   only - it is not written to Resources/Foundation/Fnd_Out/<Table>.json until a
//   developer explicitly saves a built-in layout or uses the palette's
//   developer-mode "offer" toggle.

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

If ($config_o.offer.hide.indexOf($inPath_t)<0)
	$config_o.offer.hide.push($inPath_t)
End if
