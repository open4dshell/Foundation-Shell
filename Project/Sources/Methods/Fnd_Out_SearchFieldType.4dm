//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchFieldType (dataClass; path) --> Longint

// The field type of an attribute path, followed through relations from the
//   dataclass.

// Access: Private

// Parameters:
//   $dataClass_o : Object : The dataclass the path starts from
//   $path_t : Text : An attribute path such as "LastName" or "contact.LastName"

// Returns:
//   $fieldType_i : Longint : The field type, or -1 when the path does not resolve

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

#DECLARE($dataClass_o : Object; $path_t : Text)->$fieldType_i : Integer

var $chain_c : Collection
var $current_o; $attribute_o : Object
var $i; $last_i : Integer
var $broken_b : Boolean

$fieldType_i:=-1
$chain_c:=Split string($path_t; "."; sk ignore empty strings)
$last_i:=$chain_c.length-1
$current_o:=$dataClass_o
$broken_b:=($last_i<0)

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
	$fieldType_i:=$attribute_o.fieldType
End if 
