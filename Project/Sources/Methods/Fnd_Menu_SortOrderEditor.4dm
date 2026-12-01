//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_SortOrderEditor

// Displays 4D's Order By editor.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 30, 2003
// Modified by Dave Batton on Mar 30, 2004
//   Now uses Fnd_Gen_CurrentTable rather than Current form table.
//   No longer does anything(including cause errors) if the pointer is nil.
// Modified by Mike Erickson on Sep 30 2005
//   Added a hook for ASG's QueryPack component.
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// ----------------------------------------------------

var $table_ptr : Pointer
C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

$table_ptr:=Fnd_Gen_CurrentTable

If (Not(Is nil pointer($table_ptr)))  // DB040330
	SET AUTOMATIC RELATIONS(True; True)
	
	If (Fnd_Out_Active)
		Fnd_Out_SynchroniseSelection
		ORDER BY($table_ptr->)
		Form.listData:=Create entity selection(Fnd_Gen_CurrentTable->).copy()
		Fnd_Out_Update
	Else 
		ORDER BY($table_ptr->)
	End if 
	
	SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
End if 
