//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_OnLoad

// The Select form's On Load: the two lines of text, the icon, the buttons' titles, and the
//   columns for the table's fields, which the form is built without. Runs in the form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

var $text1_t; $text2_t; $selectName_t; $currentName_t : Text
var $i : Integer
var $table_ptr; $current_ptr; $field_ptr : Pointer
var $column_o : Object
var $fields_c : Collection

Fnd_Slct_Init

$table_ptr:=Table(Form.tableNum)
$selectName_t:=Fnd_VS_TableName($table_ptr)

// The two lines of text: the host's, or made up from the table names
$text1_t:=Fnd.Slct.text1
If ($text1_t="")
	$text1_t:=Fnd_Gen_GetString("Fnd_Slct"; "MainText"; Lowercase($selectName_t))
End if

$text2_t:=Fnd.Slct.text2
If ($text2_t="")
	$current_ptr:=Fnd_Gen_CurrentTable
	If ((Not(Is nil pointer($current_ptr))) && (Table($current_ptr)#Form.tableNum))
		$currentName_t:=Fnd_VS_TableName($current_ptr)
		$text2_t:=Fnd_Gen_GetString("Fnd_Slct"; "ExplanatoryText"; Lowercase($selectName_t); Lowercase($currentName_t))
	End if
End if

Form.text1_t:=Uppercase(Substring($text1_t; 1; 1))+Substring($text1_t; 2)
Form.text2_t:=Uppercase(Substring($text2_t; 1; 1))+Substring($text2_t; 2)
Form.icon:=Fnd_Slct_LoadIcon(Fnd.Slct.icon)

// The buttons and the search box
OBJECT SET TITLE(*; "Fnd_Slct_ChooseButton_i"; Fnd_Gen_GetString("Fnd_Slct"; "Choose"))
OBJECT SET TITLE(*; "Fnd_Slct_CancelButton_i"; Fnd_Gen_GetString("Fnd_Slct"; "Cancel"))
OBJECT SET TITLE(*; "Fnd_Slct_NewButton_i"; Fnd_Gen_GetString("Fnd_Slct"; "New"))
OBJECT SET VISIBLE(*; "Fnd_Slct_NewButton_i"; Bool(Form.allowNew))
OBJECT SET TITLE(*; "Fnd_Slct_FindButton_i"; Fnd_Gen_GetString("Fnd_Slct"; "Find"))
OBJECT SET VISIBLE(*; "Fnd_Slct_FindButton_i"; Bool(Form.allowSearch))
OBJECT SET VISIBLE(*; "@_"+Choose(Is macOS; "win"; "mac"); False)  // The box drawn for the other platform
OBJECT SET PLACEHOLDER(*; "Fnd_Slct_SearchInput_"+Choose(Is macOS; "mac"; "win"); Fnd_Gen_GetString("Fnd_Slct"; "SearchHint"))

Form.search:=""
Form.searchText:=""
Form.sortBy:=""
Form.searchFields:=New collection  // The text columns, which the search box looks in
Form.typeAhead:=""

// The columns, from the fields chosen for the table
LISTBOX SET PROPERTY(*; "Fnd_Slct_List"; lk resizing mode; lk manual)
LISTBOX SET PROPERTY(*; "Fnd_Slct_List"; lk sortable; lk no)  // The dialog sorts the rows itself: Fnd_Slct_ListBoxMethod

Form.columns:=New collection
$fields_c:=Fnd_Slct_Fields($table_ptr)

For each ($field_ptr; $fields_c)
	$column_o:=Fnd_Grid_ColumnDef(Form.tableNum; $field_ptr; New object)

	If ($column_o=Null)
		Fnd_Gen_BugAlert("Fnd_Slct_Record"; "The Select window cannot show the field "+Field name($field_ptr)+" of ["+Table name($table_ptr)+"]: it is not a type a list can show.")
	Else
		Form.columns.push($column_o)
		Fnd_Grid_InsertColumn($column_o; Form.columns.length; "Fnd_Slct_List")
		LISTBOX SET COLUMN WIDTH(*; Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List"); $column_o.fo_width; $column_o.fo_minWidth; $column_o.fo_maxWidth)

		If (($column_o.fo_type=Is alpha field) | ($column_o.fo_type=Is text))
			Form.searchFields.push($column_o.fo_field)
		End if
	End if
End for each

Fnd_Slct_FillLastColumn
Fnd_Slct_UpdateButtons
GOTO OBJECT(*; "Fnd_Slct_List")  // So typing goes to the type-ahead
