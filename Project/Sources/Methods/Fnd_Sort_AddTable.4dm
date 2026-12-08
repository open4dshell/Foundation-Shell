//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_AddTable (->table{; position})

// Loads the visible, sortable fields for the specified table
//   into the field collections on Fnd.Sort.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to the table to add
//   $inPosition_i : Longint : The position in which to add the item (optional)

// Returns: Nothing

// Created by Dave Batton on Jun 25, 2003
// Modified by Dave Batton on May 21, 2004
//   Changed the method from Private to Protected.
// Modified by Gary Boudreaux on Dec 21, 2008
//  Added checks to omit deleted tables and fields
//  Used new $table_ptr variable (instead of $field_ptr) to properly reflect usage of table pointer
//  Corrected header comments to accurately describe table to use
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $inPosition_i : Integer)

var $field_ptr : Pointer
var $tableNumber_i; $fieldNumber_i; $position_i; $fieldType_i; $fieldLength_i; $lastFieldNumber_i : Integer
var $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b : Boolean


If (Count parameters>=2)
	$position_i:=$inPosition_i
Else 
	$position_i:=MAXLONG
End if 

Fnd_Sort_Init

Case of 
	: ($position_i<1)
		$position_i:=1
	: ($position_i>(Fnd.Sort.Fields_c.length+1))
		$position_i:=Fnd.Sort.Fields_c.length+1
End case 

If (Not(Is nil pointer($table_ptr)))
	$tableNumber_i:=Table($table_ptr)
	//GB20081221 - added check to exclude processing of deleted tables
	If (Is table number valid($tableNumber_i))
		$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $table_ptr)
		
		For ($fieldNumber_i; 1; $lastFieldNumber_i)
			//GB20081121 - added check to exclude processing of deleted fields
			If (Is field number valid($tableNumber_i; $fieldNumber_i))
				$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
				GET FIELD PROPERTIES($field_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b)
				
				If (Not($fieldInvisible_b))
					If (($fieldType_i#Is picture) & ($fieldType_i#Is subtable) & ($fieldType_i#Is BLOB))
						Fnd_Sort_AddItem($position_i; ""; ""; $field_ptr)
						$position_i:=$position_i+1
					End if 
				End if 
			End if 
		End for 
	End if 
End if 