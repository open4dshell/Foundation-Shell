//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Refresh

// Rebuilds the Select listbox's rows from the dialog's records: those matching the
//   search text, in the order the user has sorted them. The highlighted row stays
//   highlighted if it is still shown, and the sort arrow is drawn on its header only.
//   Runs in the Select form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

var $header_t; $sortField_t; $query_t : Text
var $index_i : Integer
var $records_es; $current_e; $column_o : Object
var $descending_b : Boolean

$records_es:=Form.allRecords

If ((Form.searchFields.length>0) && (Form.searchText#""))  // The text anywhere in any text column
	$query_t:=Form.searchFields.join(" = :1 or ")+" = :1"
	$records_es:=$records_es.query($query_t; "@"+Form.searchText+"@")
End if

If (Form.sortBy#"")
	$records_es:=$records_es.orderBy(Form.sortBy)
	$descending_b:=(Form.sortBy="@ desc")
	$sortField_t:=Substring(Form.sortBy; 1; Length(Form.sortBy)-Length(Choose($descending_b; " desc"; " asc")))
End if

$current_e:=Form.currentItem
Form.records:=$records_es
Form.currentItem:=Null

If ($current_e#Null)
	$index_i:=$current_e.indexOf($records_es)
	If ($index_i>=0)
		LISTBOX SELECT ROW(*; "Fnd_Slct_List"; $index_i+1; lk replace selection)
		OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; $index_i+1)
		Form.currentItem:=$records_es[$index_i]
	End if
End if

For each ($column_o; Form.columns)
	$header_t:=Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List")
	$header_t:=Substring($header_t; 1; Length($header_t)-Length("_Col"))+"_Hdr"
	If (OBJECT Get type(*; $header_t)#Object type unknown)
		OBJECT SET VALUE($header_t; Choose($column_o.fo_field#$sortField_t; 0; Choose($descending_b; 2; 1)))
	End if
End for each

Fnd_Slct_UpdateButtons
