//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_RelationTarget ($dataClass_t : Text; $path_t : Text) --> $target_t : Text

// The dataclass a relation path leads to from the given dataclass, or "" when the path
//   is not one: an unknown name, an attribute that is not a relation, or a path that
//   crosses no one-to-many relation and so leads to one record rather than a list.

// Access: Private

// Parameters:
//   $dataClass_t : Text : The dataclass the path starts from
//   $path_t : Text : The relation path, such as "assignment" or "invoice.lineItem"

// Returns:
//   $target_t : Text : The children's dataclass, or ""

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($dataClass_t : Text; $path_t : Text)->$target_t : Text

var $class_t; $part_t : Text
var $parts_c : Collection
var $attribute_o : Object
var $valid_b; $toMany_b : Boolean

$parts_c:=Split string($path_t; "."; sk ignore empty strings+sk trim spaces)
$class_t:=$dataClass_t
$valid_b:=(($parts_c.length>0) && (ds[$class_t]#Null))

For each ($part_t; $parts_c) Until (Not($valid_b))
	$attribute_o:=ds[$class_t][$part_t]

	Case of
		: ($attribute_o=Null)
			$valid_b:=False

		: ($attribute_o.kind="relatedEntities")
			$toMany_b:=True
			$class_t:=$attribute_o.relatedDataClass

		: ($attribute_o.kind="relatedEntity")
			$class_t:=$attribute_o.relatedDataClass

		Else
			$valid_b:=False
	End case

End for each

If ($valid_b && $toMany_b)
	$target_t:=$class_t
End if
