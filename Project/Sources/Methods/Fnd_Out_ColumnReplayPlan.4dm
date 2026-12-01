//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ColumnReplayPlan ($saved_c : Collection; $exists_c : Collection) --> $plan_c : Collection

// Works out how to put a list's columns back as the user left them. Walks the saved
//   columns (in their saved order) and keeps those named in $exists_c, numbering
//   them 1, 2, 3 ... so a saved column that this opening did not build does not
//   shift the rest along.

// Access: Private

// Parameters:
//   $saved_c : Collection : The saved columns - objects with columnName and columnWidth - or Null
//   $exists_c : Collection : The names of the columns that exist on the listbox

// Returns:
//   $plan_c : Collection : Objects {columnName; position; width}, in the order to apply them

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($saved_c : Collection; $exists_c : Collection)->$plan_c : Collection

var $saved_o : Object

$plan_c:=New collection

If ($saved_c#Null) && ($exists_c#Null)
	For each ($saved_o; $saved_c)
		If ($exists_c.indexOf($saved_o.columnName)>=0)
			$plan_c.push(New object("columnName"; $saved_o.columnName; "position"; ($plan_c.length+1); "width"; $saved_o.columnWidth))
		End if 
	End for each 
End if 
