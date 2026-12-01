//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchQuery (dataClass; searchText) --> Object

// Searches the whole dataclass for the text, in the fields declared through
//   Fnd_Out_AddSearchField. One query ORs the fields: a text field by its
//   operator, a number field when the text is a number, a date field when the
//   text is a date. Any other type is ignored.

// Access: Private

// Parameters:
//   $dataClass_o : Object : The dataclass to search
//   $searchText_t : Text : The text typed by the user

// Returns:
//   $result_es : Object : The matching entities; empty when no declared field can take the text

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

#DECLARE($dataClass_o : Object; $searchText_t : Text)->$result_es : Object

var $field_o; $parameters_o : Object
var $clauses_c : Collection
var $fieldType_i : Integer
var $number_r : Real
var $date_d : Date
var $isNumber_b : Boolean
var $name_t; $comparator_t : Text
var $value_v : Variant

$clauses_c:=New collection
$parameters_o:=New object
$isNumber_b:=Match regex("^[-+]?[0-9]+([.,][0-9]+)?$"; $searchText_t)
$number_r:=Num(Replace string($searchText_t; ","; "."); ".")
$date_d:=Fnd_Out_SearchDate($searchText_t)

For each ($field_o; Fnd.out.searchFields)
	$fieldType_i:=Fnd_Out_SearchFieldType($dataClass_o; $field_o.path)
	$comparator_t:=""
	
	Case of 
		: (($fieldType_i=Is text) || ($fieldType_i=Is alpha field))
			Case of 
				: ($field_o.operator="contains")
					$comparator_t:="="
					$value_v:=("@"+$searchText_t+"@")
					
				: ($field_o.operator="keyword")
					$comparator_t:="%"
					$value_v:=$searchText_t
					
				: ($field_o.operator="exact")
					$comparator_t:="==="
					$value_v:=$searchText_t
					
				Else 
					$comparator_t:="="
					$value_v:=($searchText_t+"@")
			End case 
			
		: ($isNumber_b && (($fieldType_i=Is integer) || ($fieldType_i=Is longint) || ($fieldType_i=Is integer 64 bits) || ($fieldType_i=Is real)))
			$comparator_t:="="
			$value_v:=$number_r
			
		: (($fieldType_i=Is date) && ($date_d#!00-00-00!))
			$comparator_t:="="
			$value_v:=$date_d
	End case 
	
	If ($comparator_t#"")
		$name_t:="p"+String($clauses_c.length+1)
		$clauses_c.push($field_o.path+" "+$comparator_t+" :"+$name_t)
		$parameters_o[$name_t]:=$value_v
	End if 
End for each 

If ($clauses_c.length=0)
	$result_es:=$dataClass_o.newSelection()
Else 
	$result_es:=$dataClass_o.query($clauses_c.join(" or "); New object("parameters"; $parameters_o))
End if 
