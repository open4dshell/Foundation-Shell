//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_RelatedPath ($dataClass_t : Text; $field_ptr : Pointer) --> $result_o : Object

// Finds the attribute path from a dataclass to a field of another table, through the
//   one direct to-one relation from that dataclass to the field's table, for example
//   "Owner.Full_Name". The attribute is named as ORDA names it, which need not be the
//   field's own name. When there is no path, because the dataclass has no such
//   relation or has more than one, or the field is not a stored attribute, path is ""
//   and reason says why, ready for a bug alert.

// Access: Private

// Parameters:
//   $dataClass_t : Text : The dataclass the path starts from
//   $field_ptr : Pointer : A pointer to a field of another table

// Returns:
//   $result_o : Object : path (Text, "" if none) and reason (Text, "" if there is a path)

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($dataClass_t : Text; $field_ptr : Pointer)->$result_o : Object

var $target_t; $name_t; $attributeName_t; $relation_t; $label_t : Text
var $fieldNumber_i; $relations_i : Integer
var $dataClass_o; $attribute_o : Object

$result_o:=New object("path"; ""; "reason"; "")

$target_t:=Table name(Table($field_ptr))
$fieldNumber_i:=Field($field_ptr)
$label_t:=("["+$target_t+"]"+Field name($field_ptr))

$dataClass_o:=ds[$dataClass_t]
If ($dataClass_o#Null)
	For each ($name_t; $dataClass_o)
		$attribute_o:=$dataClass_o[$name_t]
		If (($attribute_o.kind="relatedEntity") && ($attribute_o.relatedDataClass=$target_t))
			$relations_i:=$relations_i+1
			$relation_t:=$name_t
		End if
	End for each

	// The attribute is named as ORDA names it, which need not be the field's own name
	For each ($name_t; ds[$target_t])
		$attribute_o:=ds[$target_t][$name_t]
		If (($attribute_o.kind="storage") && (Num($attribute_o.fieldNumber)=$fieldNumber_i))
			$attributeName_t:=$name_t
		End if
	End for each
End if

Case of
	: ($relations_i=0)
		$result_o.reason:=("["+$dataClass_t+"] has no to-one relation to ["+$target_t+"], so "+$label_t+" cannot be reached. Pass a path as text.")
	: ($relations_i>1)
		$result_o.reason:=("["+$dataClass_t+"] has more than one relation to ["+$target_t+"], so "+$label_t+" is ambiguous. Pass a path as text.")
	: ($attributeName_t="")
		$result_o.reason:=($label_t+" is not a stored attribute.")
	Else
		$result_o.path:=($relation_t+"."+$attributeName_t)
End case
