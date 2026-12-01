//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterLabel ($operator_t : Text) --> $label_t : Text

// Returns what the filter panel shows for an operator key from Fnd_Incl_FilterOperators.
//   Text, date and boolean operators use the Find dialog's strings, in the user's
//   language; number operators are symbols.

// Access: Private

// Parameters:
//   $operator_t : Text : The operator's key

// Returns:
//   $label_t : Text : Its label

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($operator_t : Text)->$label_t : Text

Case of
	: ($operator_t="contains")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "StringOpContains")
	: ($operator_t="startsWith")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "StringOpStartsWith")
	: ($operator_t="is")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "StringOpIs")
	: ($operator_t="isNot")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "StringOpIsNot")
	: ($operator_t="on")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "DateOpIs")
	: ($operator_t="before")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "DateOpIsBefore")
	: ($operator_t="after")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "DateOpIsAfter")
	: ($operator_t="notOn")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "DateOpIsNot")
	: ($operator_t="true")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "BooleanOpIsTrue")
	: ($operator_t="false")
		$label_t:=Fnd_Loc_GetString("Fnd_Find"; "BooleanOpIsFalse")
	: ($operator_t="#")
		$label_t:="≠"
	: ($operator_t=">=")
		$label_t:="≥"
	: ($operator_t="<=")
		$label_t:="≤"
	Else
		$label_t:=$operator_t  // =, > and <
End case
