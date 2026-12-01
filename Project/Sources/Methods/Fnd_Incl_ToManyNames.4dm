//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ToManyNames ($dataClass_t : Text) --> $names_c : Collection

// The names of a dataclass's one-to-many relations, sorted, for a bug alert that lists
//   the relation paths an included list could use.

// Access: Private

// Parameters:
//   $dataClass_t : Text : The dataclass

// Returns:
//   $names_c : Collection : Its one-to-many relation names (Text), empty for an unknown dataclass

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($dataClass_t : Text)->$names_c : Collection

var $name_t : Text

$names_c:=New collection

If (ds[$dataClass_t]#Null)
	For each ($name_t; ds[$dataClass_t])
		If (ds[$dataClass_t][$name_t].kind="relatedEntities")
			$names_c.push($name_t)
		End if
	End for each

	$names_c:=$names_c.sort()
End if
