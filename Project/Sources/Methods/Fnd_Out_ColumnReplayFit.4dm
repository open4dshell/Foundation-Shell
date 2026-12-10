//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ColumnReplayFit ($plan_c : Collection; $widths_o : Object; $available_i : Integer) --> $fitted_c : Collection
// Takes back a saved column width that cannot be the user's own choice: one
//   that pushes the visible columns past the list's width and is wider than
//   the column's declared width. Such a column goes back to its declared width.
//   Widest first, so one clamp may leave the next column room to keep its own.
// Access: Private
// Parameters:
//   $plan_c : Collection : Fnd_Out_ColumnReplayPlan's result: {columnName; position; width}
//   $widths_o : Object : Every visible column's declared width, by column object name;
//               a hidden column is absent and is left as saved
//   $available_i : Integer : The width the columns may fill, in pixels
// Returns:
//   $fitted_c : Collection : A copy of the plan, in the same order, some widths clamped
// Created by Wayne Stewart on 2026-12-10
// ----------------------------------------------------

#DECLARE($plan_c : Collection; $widths_o : Object; $available_i : Integer)->$fitted_c : Collection

var $entry_o : Object
var $name_t : Text
var $total_i; $others_i; $declared_i : Integer

$fitted_c:=New collection
If ($plan_c#Null)
	$fitted_c:=$plan_c.copy()
End if 

If ($widths_o#Null)
	// The total as replayed: a saved width where there is one, the declared width otherwise
	For each ($name_t; $widths_o)
		$total_i:=$total_i+Num($widths_o[$name_t])
	End for each 
	For each ($entry_o; $fitted_c)
		If ($widths_o[$entry_o.columnName]#Null)
			$total_i:=$total_i-Num($widths_o[$entry_o.columnName])+Num($entry_o.width)
		End if 
	End for each 
	
	For each ($entry_o; $fitted_c.orderBy("width desc"))  // The entries are shared with $fitted_c, so a clamp lands there
		If ($widths_o[$entry_o.columnName]#Null)
			$declared_i:=Num($widths_o[$entry_o.columnName])
			$others_i:=$total_i-Num($entry_o.width)
			If ((Num($entry_o.width)>($available_i-$others_i)) & (Num($entry_o.width)>$declared_i) & ($declared_i>0))
				$total_i:=$others_i+$declared_i
				$entry_o.width:=$declared_i
			End if 
		End if 
	End for each 
End if 
