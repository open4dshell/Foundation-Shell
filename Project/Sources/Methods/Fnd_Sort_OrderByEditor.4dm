//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_OrderByEditor

// Displays the simple Sort dialog.  If the Macintosh Option key or Windows Alt
//   key is down, 4D's Order By editor is displayed instead.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 28, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Removed description of extraneous parameter in header
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
var $table_ptr : Pointer

Fnd_Sort_Init
$table_ptr:=Fnd.Sort.Table_ptr

GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

SET AUTOMATIC RELATIONS(True; True)

If (Macintosh option down)
	ORDER BY($table_ptr->)
Else 
	ORDER BY($table_ptr->)
End if 

SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
