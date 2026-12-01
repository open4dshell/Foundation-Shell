//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterQuery ($filter_o : Object) --> $query_o : Object

// Turns a list's filter into an ORDA query on its rows: the query string, with one
//   placeholder, and the value to pass for it. Null when the filter has nothing to apply
//   yet: no text typed, no number or date entered.

// The filter object: field (an attribute path), type (as Type returns it), operator (a
//   key from Fnd_Incl_FilterOperators) and value.

// ```
//   $query_o:=Fnd_Incl_FilterQuery($filter_o)
//   If ($query_o#Null)
//      $records_es:=$records_es.query($query_o.query; $query_o.value)
//   End if
// ```

// Access: Private

// Parameters:
//   $filter_o : Object : The filter

// Returns:
//   $query_o : Object : query and value, or Null

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($filter_o : Object)->$query_o : Object

var $field_t; $operator_t; $text_t; $comparison_t : Text
var $type_i : Integer

If ($filter_o#Null)
	$field_t:=String($filter_o.field)
	$type_i:=Num($filter_o.type)
	$operator_t:=String($filter_o.operator)

	Case of
		: (($type_i=Is alpha field) | ($type_i=Is text))
			$text_t:=String($filter_o.value)
			If ($text_t#"")
				Case of
					: ($operator_t="startsWith")
						$query_o:=New object("query"; $field_t+" = :1"; "value"; $text_t+"@")
					: ($operator_t="is")
						$query_o:=New object("query"; $field_t+" = :1"; "value"; $text_t)
					: ($operator_t="isNot")
						$query_o:=New object("query"; $field_t+" # :1"; "value"; $text_t)
					Else  // contains
						$query_o:=New object("query"; $field_t+" = :1"; "value"; "@"+$text_t+"@")
				End case
			End if

		: (($type_i=Is integer) | ($type_i=Is longint) | ($type_i=Is real) | ($type_i=Is integer 64 bits))
			If ((Value type($filter_o.value)=Is real) | (Value type($filter_o.value)=Is longint))
				If (Fnd_Incl_FilterOperators($type_i).indexOf($operator_t)>=0)
					$query_o:=New object("query"; $field_t+" "+$operator_t+" :1"; "value"; Num($filter_o.value))
				End if
			End if

		: ($type_i=Is date)
			If (Value type($filter_o.value)=Is date)
				If ($filter_o.value#!00-00-00!)
					Case of
						: ($operator_t="before")
							$comparison_t:="<"
						: ($operator_t="after")
							$comparison_t:=">"
						: ($operator_t="notOn")
							$comparison_t:="#"
						Else  // on
							$comparison_t:="="
					End case
					$query_o:=New object("query"; $field_t+" "+$comparison_t+" :1"; "value"; $filter_o.value)
				End if
			End if

		: ($type_i=Is boolean)
			$query_o:=New object("query"; $field_t+" = :1"; "value"; ($operator_t#"false"))
	End case
End if
