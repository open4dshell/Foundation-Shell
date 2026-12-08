//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_ReplaceString (old string; new string)

// Does a find and replace in all of the virtual table titles and field titles.
// Designed specifically to quickly replace underscores with spaces, but 
//   could also be used for other global changes.

// Access: Shared

// Parameters: 
//   $old_t : Text : The string to replace
//   $new_t : Text : The string to replace it with

// Returns: Nothing

// Created by Dave Batton on Jan 24, 2004
// [1] Modified by: John Craig (5/13/2009) - Modifications to avoid issues with deleted tables and fields
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES & SET FIELD TITLES
// Modified by: wayne Stewart (25 May 11) - will no longer try to place an initial space in a field or table name
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($old_t : Text; $new_t : Text)

var $replaceWithSpace_b : Boolean
var $entry_o; $field_o : Object

Fnd_VS_Init

$replaceWithSpace_b:=($new_t=" ")

Use (Storage.Fnd.VS)
	For each ($entry_o; Storage.Fnd.VS.tables)
		$entry_o.name:=Fnd_VS_ReplaceInName(String($entry_o.name); $old_t; $new_t; $replaceWithSpace_b)
		For each ($field_o; $entry_o.fields)
			$field_o.name:=Fnd_VS_ReplaceInName(String($field_o.name); $old_t; $new_t; $replaceWithSpace_b)
		End for each 
	End for each 
End use 

For each ($entry_o; Storage.Fnd.VS.tables)
	Fnd_VS_ApplyFieldTitles(Num($entry_o.number))
End for each 

Fnd_VS_ApplyTableTitles
