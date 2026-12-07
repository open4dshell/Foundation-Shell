//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_Init

// Builds Storage.Fnd.Reltd, the shared relation map used by the Fnd_Reltd routines.

// Access: Private

// Created by Doug Hall (030217)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $fieldNum_i; $numFields_i; $OneTable_i; $OneField_i; $tableNum_i; $numTables_i : Integer
var $map_o : Object

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Reltd=Null) || (Not(Bool(Storage.Fnd.Reltd.Initialized))))  // So we only do this once per session.
	$numTables_i:=Fnd_Shell_CommandWrapper("Get last table number")
	
	// Two collections indexed by table number (index 0 unused):
	//   one[t]  - the primary keys of the tables that t's foreign keys point to
	//   many[t] - the foreign keys in other tables that point to t
	// Each entry is {table; field}, because a shared object cannot hold a pointer;
	//   Fnd_Reltd_Pointers turns a list back into a pointer array.
	$map_o:=New object("one"; New collection; "many"; New collection; "Initialized"; True)
	For ($tableNum_i; 0; $numTables_i)
		$map_o.one.push(New collection)
		$map_o.many.push(New collection)
	End for 
	
	For ($tableNum_i; 1; $numTables_i)
		If (Is table number valid($tableNum_i))
			$numFields_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNum_i)
			For ($fieldNum_i; 1; $numFields_i)
				If (Is field number valid($tableNum_i; $fieldNum_i))
					GET RELATION PROPERTIES($tableNum_i; $fieldNum_i; $OneTable_i; $OneField_i)
					If (($OneTable_i#0) & ($OneTable_i#$tableNum_i))  // If I'm related to a table, but NOT the current table...
						If (Is table number valid($OneTable_i) & Is field number valid($OneTable_i; $OneField_i))
							$map_o.one[$tableNum_i].push(New object("table"; $OneTable_i; "field"; $OneField_i))
							$map_o.many[$OneTable_i].push(New object("table"; $tableNum_i; "field"; $fieldNum_i))
						End if 
					End if 
				End if 
			End for 
		End if 
	End for 
	
	Use (Storage.Fnd)
		If ((Storage.Fnd.Reltd=Null) || (Not(Bool(Storage.Fnd.Reltd.Initialized))))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Reltd:=OB Copy($map_o; ck shared; Storage.Fnd)  // groupWith, or the copy is refused as belonging to another group (-10724)
		End if 
	End use 
End if 
