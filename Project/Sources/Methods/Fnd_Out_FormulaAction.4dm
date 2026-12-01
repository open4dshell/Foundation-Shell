//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FormulaAction ($inIsUser_b : Boolean; $inOriginal_t : Text; $inEdited_t : Text) --> $action_t : Text

// What an edit of a column's formula means. A formula the user added is
//   changed; a field or a developer-declared formula is never redefined, so
//   an edit of it proposes a new custom column instead.

// Access: Private

// Parameters:
//   $inIsUser_b : Boolean : True when the column is a formula the user added
//   $inOriginal_t : Text : The formula as the column showed it (empty to add)
//   $inEdited_t : Text : The formula as it was left

// Returns:
//   $action_t : Text : "none" (empty or unchanged), "changeFormula" or "addFormula"
//               - the Fnd_Out_ViewOptionsApply actions of those names

// Created by Wayne Stewart (Claude) on 2026-10-13
// ----------------------------------------------------

#DECLARE($inIsUser_b : Boolean; $inOriginal_t : Text; $inEdited_t : Text)->$action_t : Text

Case of
	: ($inEdited_t="") || ($inEdited_t=$inOriginal_t)
		$action_t:="none"
	: ($inIsUser_b)
		$action_t:="changeFormula"
	Else
		$action_t:="addFormula"
End case
