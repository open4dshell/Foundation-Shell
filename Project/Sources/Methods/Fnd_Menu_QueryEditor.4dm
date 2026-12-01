//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_QueryEditor ({$skipHook_b : Boolean})

// Displays 4D's Query Editor for the current table, through Fnd_Hook_Shell_QueryEditor if
//   the host has it. Pass True to skip the hook, as Fnd_Hook_Shell_Find does when Option
//   (Alt on Windows) was held down: the Query Editor hook would read the key again.

// Access: Shared

// Parameters:
//   $skipHook_b : Boolean : True to display 4D's Query Editor without calling the hook (optional)

// Returns: Nothing

// Created by Dave Batton on Nov 30, 2003
// Modified by Dave Batton on Mar 30, 2004
//   Now uses Fnd_Gen_CurrentTable rather than Current form table.
//   No longer does anything (including cause errors) if the pointer is nil.
// Modified by: Walt Nelson (2/18/10) - added Fnd_Hook_Shell_QueryEditor check per Michael Check
//  moved Mike E's check for QueryPack to Fnd_Hook_Shell_QueryEditor
// Modified by: Walt Nelson (2/23/10) - to use preserve automatic relations status
// Mod by Wayne Stewart, (2022-04-21) - Added Fnd_Out support
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($skipHook_b : Boolean)

var $table_ptr : Pointer
C_BOOLEAN($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

GET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)

$table_ptr:=Fnd_Gen_CurrentTable

If (Not(Is nil pointer($table_ptr)))  // DB040330
	SET AUTOMATIC RELATIONS(True; True)
	
	If (Fnd_Out_Active)  // If we are using Fnd_Out make certain the current selection matches the entity selection
		Fnd_Out_SynchroniseSelection
	End if 
	
	If ((Not($skipHook_b)) && (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_QueryEditor")=1))
		EXECUTE METHOD("Fnd_Hook_Shell_QueryEditor"; *)
	Else 
		QUERY($table_ptr->)
	End if 
	
	SET AUTOMATIC RELATIONS($one_b; $many_b)  // Modified by: Walt Nelson (2/23/10)
	If (OK=1)
		Fnd_Gen_SelectionChanged  // Always call this after changing the selection.
	End if 
End if 
