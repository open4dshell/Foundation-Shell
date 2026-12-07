//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_WasSubtable (->table) --> Boolean

// Returns true if the referenced table was a subtable
// Test is done on the "id_added_by_converter" field name.

// Access: Private

// Parameters: 
//   $table_ptr : Pointer : A table

// Returns: 
//   $wasSubtable_b : Boolean : True if the table was converted from a subtable

// Based on the WasSubtable method donated by by Jérôme Pupier
// WBS 03 December 2024: Swap to var syntax for declarations
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$wasSubtable_b : Boolean

var $tableNum_i; $loop_i; $lastFieldNumber_i : Integer
var $fieldName_t : Text


$wasSubtable_b:=False
$tableNum_i:=Table($table_ptr)
$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; New collection($tableNum_i))

// Loop reverse order, just for a little optimization.
For ($loop_i; $lastFieldNumber_i; 1; -1)
	If (Is field number valid($tableNum_i; $loop_i))
		$fieldName_t:=Field name($tableNum_i; $loop_i)
		If ($fieldName_t="id_added_by_converter")
			$wasSubtable_b:=True
			$loop_i:=0
		End if 
	End if 
	
End for 

