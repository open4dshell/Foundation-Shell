//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_LayoutPosition ($columns_c : Collection; $saved_c : Collection; $field_t : Text) --> $position_i : Integer

// Where a column being added goes, so the columns come out in the user's saved order:
//   before the first column already in the list that the saved layout puts after it.
//   A column the saved layout does not know goes after the ones it does, in the order
//   the columns are added.

// Access: Private

// Parameters:
//   $columns_c : Collection : The list's columns so far, in order (fo_field on each)
//   $saved_c : Collection : The saved layout's columns, in order (field on each), or Null
//   $field_t : Text : The new column's fo_field

// Returns:
//   $position_i : Integer : Its column number, 1 for the first

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($columns_c : Collection; $saved_c : Collection; $field_t : Text)->$position_i : Integer

var $rank_i; $other_i; $i : Integer
var $order_c : Collection

$position_i:=$columns_c.length+1

If ($saved_c#Null)
	$order_c:=$saved_c.extract("field")
	$rank_i:=$order_c.indexOf($field_t)

	If ($rank_i>=0)
		For ($i; $columns_c.length; 1; -1)  // The first column ranked after this one, or not ranked at all
			$other_i:=$order_c.indexOf($columns_c[$i-1].fo_field)
			If (($other_i<0) | ($other_i>$rank_i))
				$position_i:=$i
			End if
		End for
	End if
End if
