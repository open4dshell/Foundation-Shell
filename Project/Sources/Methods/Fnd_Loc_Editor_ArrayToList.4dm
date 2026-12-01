//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor_ArrayToList (->array; list name)

// A wrapper for 4D's ARRAY TO LIST command. This routine always
//   appends an asterisk to the list name, so that we don't mess up the original.
// See also the Fnd_Loc_ListToArray method.

// Access: Private

// Parameters: 
//   $array_ptr : Pointer : The text array
//   $inListName_t : Text : The list name

// Returns: Nothing

// Created by Dave Batton on Jun 13, 2004
// Modified by : Vincent Tournier (6/17/2011)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($array_ptr : Pointer; $inListName_t : Text)

var $listName_t : Text

$listName_t:=$inListName_t

$listName_t:=$listName_t+"*"
// BEGIN Modified by : Vincent Tournier (6/17/2011)
// ARRAY TO LIST($array_ptr->;$listName_t)
Fnd_Loc_ArrayToList($array_ptr; $listName_t)
// END Modified by : Vincent Tournier (6/17/2011)
