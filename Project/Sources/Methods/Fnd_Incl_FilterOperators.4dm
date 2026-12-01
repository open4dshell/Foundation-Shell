//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterOperators ($type_i : Integer) --> $operators_c : Collection

// Returns the filter operators for a column of the given 4D type, the default first.
//   A type the filter does not offer (time, picture) gives an empty collection.

// ```
//   Text, alpha       contains, startsWith, is, isNot
//   Integer, real     =, #, >, >=, <, <=
//   Date              on, before, after, notOn
//   Boolean           true, false
// ```

// Access: Private

// Parameters:
//   $type_i : Integer : The column's type, as Type returns it

// Returns:
//   $operators_c : Collection : The operators' keys

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($type_i : Integer)->$operators_c : Collection

Case of
	: (($type_i=Is alpha field) | ($type_i=Is text))
		$operators_c:=New collection("contains"; "startsWith"; "is"; "isNot")

	: (($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is integer 64 bits))
		$operators_c:=New collection("="; "#"; ">"; ">="; "<"; "<=")

	: ($type_i=Is date)
		$operators_c:=New collection("on"; "before"; "after"; "notOn")

	: ($type_i=Is boolean)
		$operators_c:=New collection("true"; "false")

	Else
		$operators_c:=New collection
End case
