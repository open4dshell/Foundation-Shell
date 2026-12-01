//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_Now ("Query" or "Query Selection")

// Finishes up the built search.  This is separate from the Fnd_Find_Engine routine
//   so it's possible to change the dialog to a multi-criteria find.

// Access: Shared

// Parameters: 
//   $searchScope_t : Text : Either "Query" or "Query Selection"

// Returns: Nothing

// Created by David Robbins many years ago.
// Modified by Dave Batton on June 25, 2003.
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($searchScope_t : Text)

var $method_t : Text
var $table_ptr : Pointer
C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)


$table_ptr:=Fnd.Find.Table_ptr
$method_t:=String(Fnd.Find.MethodNames_c[Fnd.Find.FieldIndex_i])

If ($method_t="")
	SET AUTOMATIC RELATIONS(True; True)
	
	If ($searchScope_t="Query")
		QUERY($table_ptr->)
	Else 
		QUERY SELECTION($table_ptr->)
	End if 
	
	SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
End if 