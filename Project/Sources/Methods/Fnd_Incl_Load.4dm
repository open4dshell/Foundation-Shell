//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_Load ($list_t : Text)

// Fills an attached list with the current record's children, narrowed by the list's
//   filter and in its sort order, draws the sort arrow, and highlights again the rows
//   that were highlighted and are still there. A new, unsaved record has no children.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $parentClass_t; $primaryKey_t; $part_t; $sortField_t; $header_t : Text
var $index_i : Integer
var $table_ptr : Pointer
var $state_o; $parent_e; $entity_e; $query_o; $column_o : Object
var $descending_b : Boolean
var $records_es; $highlighted_es : Object
var $value_v; $key_v : Variant

$state_o:=Fnd_Incl_List($list_t)
$table_ptr:=Table(Num($state_o.parentTable))  // The input form's table: in the subform, Current form table is Nil
$parentClass_t:=Table name($table_ptr)

If (Not(Is new record($table_ptr->)))
	$primaryKey_t:=ds[$parentClass_t].getInfo().primaryKey
	$key_v:=Field(Table($table_ptr); ds[$parentClass_t][$primaryKey_t].fieldNumber)->
	$parent_e:=ds[$parentClass_t].get($key_v)

	If ($parent_e#Null)
		$value_v:=$parent_e

		For each ($part_t; Split string($state_o.relation; "."; sk ignore empty strings+sk trim spaces))
			If ($value_v#Null)
				$value_v:=$value_v[$part_t]
			End if
		End for each

		If (Value type($value_v)=Is object)
			If (OB Instance of($value_v; 4D.EntitySelection))
				$records_es:=$value_v
			End if
		End if
	End if
End if

If ($records_es=Null)
	$records_es:=ds[$state_o.dataClass].newSelection()
End if

$query_o:=Fnd_Incl_FilterQuery($state_o.filter)
If ($query_o#Null)
	$records_es:=$records_es.query($query_o.query; $query_o.value)
End if

// The listbox does not sort itself (Fnd_Incl_Attach turns that off): sortBy is the column's
//   attribute path, or "Formula: " and its expression, then " asc" or " desc"
$descending_b:=($state_o.sortBy="@ desc")
Case of
	: ($descending_b)
		$sortField_t:=Substring($state_o.sortBy; 1; Length($state_o.sortBy)-Length(" desc"))
	: ($state_o.sortBy="@ asc")
		$sortField_t:=Substring($state_o.sortBy; 1; Length($state_o.sortBy)-Length(" asc"))
	Else
		$sortField_t:=$state_o.sortBy
End case
Case of
	: ($state_o.sortBy="")
	: ($state_o.sortBy="Formula:@")
		$records_es:=$records_es.orderByFormula(Formula from string(Replace string($sortField_t; "Formula: "; "")); Choose($descending_b; dk descending; dk ascending))
	Else
		$records_es:=$records_es.orderBy($state_o.sortBy)
End case

$highlighted_es:=$state_o.highlighted
$state_o.records:=$records_es

If ($highlighted_es#Null)
	If ($highlighted_es.length>0)
		LISTBOX SELECT ROW(*; "List"; 0; lk remove from selection)

		For each ($entity_e; $highlighted_es)
			$index_i:=$entity_e.indexOf($records_es)
			If ($index_i>=0)
				LISTBOX SELECT ROW(*; "List"; $index_i+1; lk add to selection)
			End if
		End for each
	End if
End if

// The sort arrow, on the sorted column's header only
For each ($column_o; $state_o.columns)
	$header_t:=Fnd_Grid_ColumnName($list_t; $column_o.fo_field)
	$header_t:=Substring($header_t; 1; Length($header_t)-Length("_Col"))+"_Hdr"
	If (OBJECT Get type(*; $header_t)#Object type unknown)
		OBJECT SET VALUE($header_t; Choose($column_o.fo_field#$sortField_t; 0; Choose($descending_b; 2; 1)))
	End if
End for each

Fnd_Incl_UpdateButtons($list_t)
