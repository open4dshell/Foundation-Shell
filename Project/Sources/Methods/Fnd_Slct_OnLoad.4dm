//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_OnLoad

// The Select form's On Load: the two lines of text, the icon, the buttons' titles, the
//   search box's hint, the columns for the declared or default fields, which the form is
//   built without, and the opening sort. Runs in the form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - Columns, search fields, hint and opening sort from the Fnd_Slct_Table definition; Find moves left when there is no New; taller rows for pictures
// ----------------------------------------------------

var $text1_t; $text2_t; $selectName_t; $currentName_t; $hint_t; $searchName_t; $sortBy_t : Text
var $table_ptr; $current_ptr : Pointer
var $column_o; $spec_o : Object
var $columns_c : Collection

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
If (Not(Bool(Form.allowNew)))
	OBJECT MOVE(*; "Fnd_Slct_FindButton_i"; -92; 0)  // Into the hidden New button's place
End if
OBJECT SET VISIBLE(*; "@_"+Choose(Is macOS; "win"; "mac"); False)  // The box drawn for the other platform

$hint_t:=Fnd.Slct.searchHint
If (Length($hint_t)=0)
	$hint_t:=Fnd_Gen_GetString("Fnd_Slct"; "SearchHint")
End if
$searchName_t:=Choose(Is macOS; "mac"; "win")
OBJECT SET PLACEHOLDER(*; "Fnd_Slct_SearchInput_"+$searchName_t; $hint_t)
If (Length(Fnd.Slct.searchTooltip)>0)
	OBJECT SET HELP TIP(*; "Fnd_Slct_SearchInput_"+$searchName_t; Fnd.Slct.searchTooltip)
	OBJECT SET HELP TIP(*; "Fnd_Slct_SearchIcon_"+$searchName_t; Fnd.Slct.searchTooltip)
End if

Form.search:=""
Form.searchText:=""
Form.searchFields:=New collection  // The text columns, which the search box looks in
Form.typeAhead:=""

If (Num(Form.rowHeight)>0)  // Set by Fnd_Slct_Dialog for a list with a picture column
	LISTBOX SET ROWS HEIGHT(*; "Fnd_Slct_List"; Num(Form.rowHeight); lk pixels)
End if

// The columns, from the fields chosen for the table
LISTBOX SET PROPERTY(*; "Fnd_Slct_List"; lk resizing mode; lk manual)
LISTBOX SET PROPERTY(*; "Fnd_Slct_List"; lk sortable; lk no)  // The dialog sorts the rows itself: Fnd_Slct_ListBoxMethod

Form.columns:=New collection
$columns_c:=Fnd_Slct_Fields($table_ptr)

For each ($spec_o; $columns_c)
	$column_o:=Fnd_Grid_ColumnDef(Form.tableNum; $spec_o.field; $spec_o.given)

	If ($column_o=Null)
		Fnd_Gen_BugAlert("Fnd_Slct_Record"; "The Select window cannot show a column of ["+Table name($table_ptr)+"]: it is not a type a list can show.")
	Else
		Form.columns.push($column_o)
		Fnd_Grid_InsertColumn($column_o; Form.columns.length; "Fnd_Slct_List")
		LISTBOX SET COLUMN WIDTH(*; Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List"); $column_o.fo_width; $column_o.fo_minWidth; $column_o.fo_maxWidth)

		If (($column_o.fo_type=Is alpha field) | ($column_o.fo_type=Is text))
			Form.searchFields.push($column_o.fo_field)
		End if
	End if
End for each

If (Fnd.Slct.searchFields.length>0)  // The host chose where the search box looks
	Form.searchFields:=Fnd.Slct.searchFields.copy()
End if

// The opening sort: "path asc, path2 desc". Update draws the arrow and orders the rows
$sortBy_t:=Fnd_Slct_SortBy(Form.columns)
Form.sortBy:=$sortBy_t
If (Length($sortBy_t)>0)
	Fnd_Slct_Update
End if

Fnd_Slct_FillLastColumn
Fnd_Slct_UpdateButtons
