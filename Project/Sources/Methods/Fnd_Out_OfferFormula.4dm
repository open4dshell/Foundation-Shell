//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_OfferFormula ($inFormula_t : Text; $inTitle_t : Text; $inType_i : Integer)

// Developer configuration hook: declares a formula the View Options palette
//   should offer under the table's "Other Columns" block, even though it
//   isn't a plain attribute path. The formula is normalised (trimmed) before
//   it's compared or stored, exactly as Fnd_Out_AddField normalises a
//   "Formula: " fo_field, so the two never drift into near-duplicate text.
//   A formula the host has already added as a real column through
//   Fnd_Out_AddField is not duplicated - Fnd_Out_CandidateColumns skips a
//   declared formula that matches an already-defined column.

// Calling this twice for the same formula (after trimming) is a no-op - the
//   second call is silently ignored rather than adding a duplicate entry.

// A host method called from the formula must be shared ("Shared by components and host database"):
//   Foundation evaluates the formula in the component, which cannot see a method that is not.

// Access: Shared

// Parameters:
//   $inFormula_t : Text : The formula expression, e.g. "This.fullName()"
//   $inTitle_t : Text : The column header offered for it
//   $inType_i : Integer : The 4D field type the formula returns

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inFormula_t : Text; $inTitle_t : Text; $inType_i : Integer)

var $config_o : Object
var $normalised_t : Text
var $existing_o : Object

Fnd_Out_Init

If (Fnd.out.currentTable=0)
	Fnd.out.currentTable:=Table(Fnd_Gen_CurrentTable)
End if

$config_o:=Fnd_Out_DevConfigForTable(Fnd.out.currentTable)
$normalised_t:=Fnd_Text_Trim($inFormula_t)

$existing_o:=$config_o.formulas.query("formula = :1"; $normalised_t).first()

If ($existing_o=Null)
	$config_o.formulas.push(New object("formula"; $normalised_t; "title"; $inTitle_t; "type"; $inType_i))
End if
