//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_ArrayToList($array_ptr;$listName_t)

// Updates list in the host database.

// Access: Shared

// Parameters: 
//   $array_ptr : Pointer : The text array
//   $listName_t : Text : The list name


// Returns: Nothing
// Created by : Vincent Tournier
// Date created : 06/17/11, 15:36:24
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($array_ptr : Pointer; $listName_t : Text)

EXECUTE METHOD("Fnd_Host_ArrayToList"; *; $array_ptr; $listName_t)

