//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_AddSearchField ($field_v : Variant {; $operator_t : Text {; $title_t : Text}})

// Declares a field the next Select dialog's search box looks in, after Fnd_Slct_Table.
//   Call it once for each field. With none declared, the box looks in every text
//   column. The field is a pointer to a field of the declared table, a pointer to a
//   field of another table (reached as Fnd_Slct_AddField does), an attribute path as
//   text, or an object whose fo_field is the path. The field must be text or alpha, and
//   need not be one of the columns.

// The parameters are those of Fnd_Out_AddSearchField, so one set of calls can serve
//   both. The Select search box always finds the text anywhere in the field, whatever
//   operator is given, and has no field list to title, so both are accepted and
//   ignored.

// Access: Shared

// Parameters:
//   $field_v : Variant : A field pointer, an attribute path or a search object
//   $operator_t : Text : Accepted and ignored: the Select search always means contains (optional)
//   $title_t : Text : Accepted and ignored (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($field_v : Variant; $operator_t : Text; $title_t : Text)

var $resolved_o; $column_o : Object
var $path_v : Variant

Fnd_Slct_Init

If (Value type($field_v)=Is object)
	$path_v:=String($field_v.fo_field)  // A search object: its fo_field is the path
Else
	$path_v:=$field_v
End if

$resolved_o:=Fnd_Slct_ResolveField($path_v; "Fnd_Slct_AddSearchField")

If ($resolved_o#Null)
	$column_o:=Fnd_Grid_ColumnDef(Fnd.Slct.tableNum; $resolved_o.field; New object)

	Case of
		: ($column_o=Null)
			Fnd_Gen_BugAlert("Fnd_Slct_AddSearchField"; "The search box cannot look in "+$resolved_o.label+": it is not a field of ["+Table name(Fnd.Slct.tableNum)+"].")
		: (($column_o.fo_type#Is alpha field) & ($column_o.fo_type#Is text))
			Fnd_Gen_BugAlert("Fnd_Slct_AddSearchField"; "The search box looks only in text fields, and "+$resolved_o.label+" is not one.")
		Else
			Fnd.Slct.searchFields.push($column_o.fo_field)
	End case
End if
