//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_FieldPointer (dataClass; path) --> Pointer

// A pointer to the field an attribute path ends at, followed through relations
//   from the dataclass.

// Access: Private

// Parameters:
//   $dataClass_o : Object : The dataclass the path starts from
//   $path_t : Text : An attribute path such as "LastName" or "contact.LastName"

// Returns:
//   $field_ptr : Pointer : The field, or a nil pointer when the path does not end at a stored field

// Created by Wayne Stewart (Claude) on 2026-11-08
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_SearchFieldPointer
// ----------------------------------------------------

#DECLARE($dataClass_o : Object; $path_t : Text)->$field_ptr : Pointer

var $chain_c : Collection
var $current_o; $attribute_o : Object
var $i; $last_i : Integer
var $broken_b : Boolean

$chain_c:=Split string($path_t; "."; sk ignore empty strings)
$last_i:=$chain_c.length-1
$current_o:=$dataClass_o
$broken_b:=(($last_i<0) || ($dataClass_o=Null))

For ($i; 0; $last_i)
	If (Not($broken_b))
		$attribute_o:=$current_o[$chain_c[$i]]
		
		If ($attribute_o=Null)
			$broken_b:=True
			
		Else 
			If ($i<$last_i)
				If (Value type($attribute_o.relatedDataClass)=Is text)
					$current_o:=ds[$attribute_o.relatedDataClass]
				Else 
					$broken_b:=True
				End if 
			End if 
		End if 
	End if 
End for 

If (Not($broken_b))
	If (($attribute_o.kind="storage") && (Value type($attribute_o.fieldNumber)=Is real))
		$field_ptr:=Field($current_o.getInfo().tableNumber; $attribute_o.fieldNumber)
	End if 
End if 
