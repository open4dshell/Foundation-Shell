//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_ShowSet (table Pointer {; Set Name to Use})

// Create and show the proper related set for table $1
// Use the current selection unless $2 is given.

// Access: Shared

// Parameters: 
//   $RelatedTable_ptr : Pointer : Table pointer
//   $SetToUse_t : Text : A set name to use

// Created by Doug Hall (20030317)

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($RelatedTable_ptr : Pointer; $SetToUse_t : Text)

If (Count parameters>1)
	USE SET($SetToUse_t)
	// Generally, things should be destroyed at the same level they're created.
	// However, since we're opening a separate process with a copy of this set, I'm clearing it here.
	CLEAR SET($SetToUse_t)
End if 

If (Records in selection($RelatedTable_ptr->)>0)
	CREATE SET($RelatedTable_ptr->; Fnd_Reltd_SetName($RelatedTable_ptr))
	UNLOAD RECORD($RelatedTable_ptr->)
	Fnd_IO_DisplayTable($RelatedTable_ptr; True)
Else 
	Fnd_Dlg_Alert("There are no related "+Fnd_VS_TableName($RelatedTable_ptr)+" records to display.")
End if 