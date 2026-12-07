//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_AddTable (->table)

// Adds the specified table, and all of its fields, to the virtual structure arrays.
// Doesn't call 4D's SET TABLE TITLES command.
// This is a private method. To add a table the developer will normally call
//   the Fnd_VS_ShowTable method.
// We don't use semaphores here. We assume the calling process is
//   using the semaphore.

// Access: Private

// Parameters: 
//   $table_ptr : Pointer : The table to add

// Returns: Nothing

// Created by Dave Batton on Mar 4, 2004
// Modified by Dave Batton on Feb 13, 2005
//   Added some code to deal with problem characters in the names of deleted tables.
// [1] Modified by: John Craig (5/13/2009) - Modifications to avoid issues with deleted tables and fields
// [2] Added by: John Craig (7/2/09) - This prevents blank entries from being added to the array which 4D does not like in the SET FIELD TITLES method
// Modification : Vincent TOURNIER (12/9/11)
// WBS 30 NOV 2024: Swap to Var and Declare
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)

var $tableNumber_i; $fieldNumber_i; $lastFieldNumber_i : Integer
var $tableName_t : Text
var $fields_c : Collection

$tableNumber_i:=Table($table_ptr)

If (Is table number valid($tableNumber_i))
	
	If (Fnd_VS_NbrValidFields($tableNumber_i)>0)  // any valid field in this table? Modification : Vincent TOURNIER(9/12/11)
		
		// This routine sometimes gets deleted tables from 4D 2004. These start with "(" which
		// isn't a valid table name. So these must be changed to valid table names
		// before we can continue.
		// We only handle deleted tables here. Any other errors are up to the developer to fix.
		$tableName_t:=Table name($tableNumber_i)
		If ($tableName_t="(@")
			$tableName_t:=Replace string($tableName_t; "("; "x")
			$tableName_t:=Replace string($tableName_t; ")"; "")
			$tableName_t:=Replace string($tableName_t; "."; "")
			$tableName_t:=Replace string($tableName_t; "-"; "")
		End if 
		
		$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNumber_i)
		
		// Built as a plain object, then copied into Storage's shared group: a fresh shared
		//   collection is outside the group, so a Use on Storage would not cover filling it.
		$fields_c:=New collection
		For ($fieldNumber_i; 1; $lastFieldNumber_i)
			If (Is field number valid($tableNumber_i; $fieldNumber_i))  // [2] Added by: John Craig(7/2/9) - no blank entries
				$fields_c.push(New object("number"; $fieldNumber_i; "name"; Field name($tableNumber_i; $fieldNumber_i)))
			End if 
		End for 
		
		Use (Storage.Fnd.VS)
			Storage.Fnd.VS.tables.push(OB Copy(New object("number"; $tableNumber_i; "name"; $tableName_t; "fields"; $fields_c); ck shared; Storage.Fnd.VS))
		End use 
	End if 
End if 
