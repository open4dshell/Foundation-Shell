//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Find

// The Select window's Find button: shows Foundation's Find dialog (or the host's
//   Fnd_Hook_Shell_Find) for the listed table, and lists what it finds. The table's
//   own selection and Foundation's current table are put back afterwards.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

var $saved_t : Text
var $table_ptr; $currentTable_ptr : Pointer

$table_ptr:=Table(Form.tableNum)
$currentTable_ptr:=Fnd_Gen_CurrentTable

$saved_t:="Fnd_Slct_Find_"+String(Current process)
COPY NAMED SELECTION($table_ptr->; $saved_t)
USE ENTITY SELECTION(Form.allRecords)  // So Find can search within the listed records

Fnd_Gen_CurrentTable($table_ptr)
Fnd_Find_Init
Fnd.Find.Table_ptr:=$table_ptr  // Fnd.Find may have been set up for another table in this process
Fnd_Wnd_Position(Fnd_Wnd_CenterOnWindow)  // Not a sheet on top of the Select sheet

Fnd_Menu_Find

If (OK=1)
	Form.allRecords:=Create entity selection($table_ptr->)
	Fnd_Slct_SearchRun(Form.searchText)
	If (Form.records.length>0)
		LISTBOX SELECT ROW(*; "Fnd_Slct_List"; 1; lk replace selection)
		OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; 1)
		Form.currentItem:=Form.records[0]
		Fnd_Slct_UpdateButtons
	End if
End if

USE NAMED SELECTION($saved_t)
CLEAR NAMED SELECTION($saved_t)
Fnd_Gen_CurrentTable($currentTable_ptr)
