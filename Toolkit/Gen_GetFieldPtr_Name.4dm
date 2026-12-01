//%attributes = {"invisible":true,"lang":"en"}
// ----------------------------------------------------
// Project Method: Gen_GetFieldPtr_Name (->table) --> Pointer

// Returns a pointer to the identifying name of the specified table.
// Called by Gen_WindowTitle for every table without its own title override.

// Parameters:
//   $1 : Pointer : A table

// Returns:
//   $0 : Pointer : The table's name field

// Created by Dave Batton on Mar 9, 2006
// Genericised for reuse: the per-table override is commented out as an example.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$field_ptr : Pointer

var $tableNumber_i; $fieldNumber_i; $fieldCount_i : Integer

$tableNumber_i:=Table($table_ptr)
$fieldCount_i:=Fnd_Shell_CommandWrapper("Get last field number"; $tableNumber_i)  // Renamed between 20 and 21; the wrapper calls it by number

For ($fieldNumber_i; 1; $fieldCount_i)
	If (Is field number valid($tableNumber_i; $fieldNumber_i))
		If (Field name($tableNumber_i; $fieldNumber_i)="Name")
			break
		End if 
	End if 
End for 

If ($fieldNumber_i>$fieldCount_i)  // We couldn't find one

	Case of 
			//  You might want to point to a different field
			//: ($table_ptr=(->[Products]))
			// $field_ptr:=->[Products]ProductNumber

		Else 
			//  Return the first text or alpha field, most likely the ID field
			$fieldNumber_i:=0
			Repeat 
				$fieldNumber_i:=$fieldNumber_i+1
				$field_ptr:=Field(Table($table_ptr); $fieldNumber_i)
			Until ((Type($field_ptr->)=Is alpha field) | (Type($field_ptr->)=Is text) | ($fieldNumber_i>=$fieldCount_i))

	End case 

Else 
	$field_ptr:=Field($tableNumber_i; $fieldNumber_i)
End if 
