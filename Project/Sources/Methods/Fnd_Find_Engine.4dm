//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Find_Engine ("Query" or "Query Selection" {; radio button code})


// Does the grunt work.


// Access: Shared

// Parameters: 

//   $searchScope_t : Text : Either "Query" or "Query Selection"

//   $radioButton_i : Integer : 1 search all, 2 search selection, 3 add to selection, 4 omit from selection (optional; passed on to a custom search method)


// Returns: Nothing


// Created by Dave Batton on Jul 15, 2003

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($searchScope_t : Text; $radioButton_i : Integer)

var $operator_t; $method_t; $label_t; $search_t : Text
var $field_ptr : Pointer
var $fieldType_t; $i; $index_i : Integer


$index_i:=Fnd.Find.FieldIndex_i  // The dialog's choices, 0-based.
$operator_t:=String(Fnd.Find.OperatorCodes_c[Fnd.Find.OperatorIndex_i])
$method_t:=String(Fnd.Find.MethodNames_c[$index_i])

If ($method_t#"")
	$label_t:=Fnd.Find.FieldNames_c[$index_i]
	$search_t:=Replace string(Fnd.Find.SearchString_t; "\""; "\"+"+Command name(90)+"(34)+\"")  // Replace quotes with something we can pass.  90=Char.
	
	// execute the method with these parameters: (label; operator; search string; radio button)
	
	$method_t:=$method_t+"(\""+$label_t+"\";\""+$operator_t+"\";\""+$search_t+"\";"+String($radioButton_i)+")"
	EXECUTE FORMULA($method_t)
	
Else 
	$field_ptr:=Fnd.Find.Fields_c[$index_i]
	$fieldType_t:=Fnd.Find.FieldTypes_c[$index_i]
	
	If ($fieldType_t=Pointer array)
		Fnd_Find_Engine2($searchScope_t; $field_ptr->{1}; $operator_t)
		For ($i; 2; Size of array($field_ptr->))
			Fnd_Find_Engine3($searchScope_t; $field_ptr->{$i}; $operator_t)
		End for 
	Else 
		Fnd_Find_Engine2($searchScope_t; $field_ptr; $operator_t)
	End if 
	
End if 