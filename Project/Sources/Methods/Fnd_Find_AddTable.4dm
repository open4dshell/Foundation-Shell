//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_AddTable (->table{; position})

// Loads the visible, searchable fields for the specified table
//   into the Fnd.Find collections.

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : A pointer to the table to add
//   $inPosition_i : Longint : The position in which to add the item (optional)

// Returns: Nothing

// Created by Dave Batton on Jun 25, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//  Added checks to omit deleted tables and fields
//  Used new $table_ptr variable (instead of $field_ptr) to properly reflect usage of table pointer
//  Corrected header comments to accurately describe table to use
// Modified by Doug Hall on Feb 7, 2023
//  Use Fnd_Find_AddField rather than Fnd_Find_AddItem.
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

Fnd_Find_Init

Case of 
	: ($position_i<1)
		$position_i:=1
	: ($position_i>(Fnd.Find.Fields_c.length+1))
		$position_i:=Fnd.Find.Fields_c.length+1
End case 

If (Not(Is nil pointer($table_ptr)))
	$tableNumber_i:=Table($table_ptr)
	//GB20081208 - added check to exclude processing of deleted tables
	If (Is table number valid($tableNumber_i))
		$lastFieldNumber_i:=Fnd_Shell_CommandWrapper("Get last field number"; $table_ptr)
		
		For ($fieldNumber_i; 1; $lastFieldNumber_i)
			//GB20081112 - added check to exclude processing of deleted fields
			If (Is field number valid($tableNumber_i; $fieldNumber_i))
				$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
				GET FIELD PROPERTIES($field_ptr; $fieldType_i; $fieldLength_i; $fieldIndexed_b; $fieldUnique_b; $fieldInvisible_b)
				
				If (Not($fieldInvisible_b))
					If (($fieldType_i#Is picture) & ($fieldType_i#Is subtable) & ($fieldType_i#Is BLOB) & ($fieldType_i#Is object))
						Fnd_Find_AddField($field_ptr; $position_i)  // JDH 20230207
						// Fnd_Find_AddItem($position_i; ""; ""; $field_ptr)
						$position_i:=$position_i+1
					End if 
				End if 
			End if 
		End for 
	End if 
End if 

//GB: previous attempt - not as clean a way to do it
//For ($fieldNumber_i;1;Get last field number($field_ptr))
//$field_ptr:=Field($tableNumber_i;$fieldNumber_i)
//GET FIELD PROPERTIES($field_ptr;$fieldType_i;$fieldLength_i;$fieldIndexed_b;$fieldUnique_b;$fieldInvisible_b)
//
//If (Not($fieldInvisible_b))
//  `GB20081112 - added last exclusion clause (for deleted fields)
//If (($fieldType_i#Is Picture ) & ($fieldType_i#Is Subtable ) & ($fieldType_i#Is BLOB ) & ($fieldType_i#Is Undefined ))
//Fnd_Find_AddItem ($position_i;"";"";$field_ptr)
//$position_i:=$position_i+1
//End if 
//End if 
//End for 