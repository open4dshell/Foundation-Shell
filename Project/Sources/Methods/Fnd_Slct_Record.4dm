//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Record (->table {; $selection_t : Text {; $allowSearch_b : Boolean {; $allowNew_b : Boolean}}}) --> $recordNumber_i : Integer

// Shows a window listing a table's records, with the columns declared by
//   Fnd_Slct_Table and Fnd_Slct_AddField (or Fnd_Slct_SetFields), and returns the record
//   the user picks. The user sorts by
//   clicking a column header, types in the list to jump to a row in the sorted column,
//   and types in the search box to narrow the rows to those with the text in any text
//   column. A double-click chooses a row.

// The selection is: "Empty" or empty text, no records; "Current", the table's current
//   selection (the default); "All", every record; or the name of a set. The table's
//   own selection is not changed by showing the window. When a record is chosen it
//   becomes the table's current record, alone in its selection, and its record number
//   is returned. Turn on $allowSearch_b to show a Find button, which opens
//   Foundation's Find dialog for the table, and $allowNew_b to show a New button.

// The window is sized from the width of its columns and the number of records, between
//   440 pixels wide and nine-tenths of the screen, and at least twelve rows tall and at
//   most two-thirds of the screen. The width is remembered for each chooser on this
//   machine: the user's own, or else what the columns needed last time; Fnd_Slct_WindowGeometry sets a size of the host's own.

// What the host declares for one dialog is declared just before it: Fnd_Slct_Table
//   (the table, which starts a fresh definition), Fnd_Slct_AddField (a column),
//   Fnd_Slct_Sort (the opening sort), Fnd_Slct_AddSearchField and Fnd_Slct_SearchHint
//   (the search box) and Fnd_Slct_FormText (the two lines of text). When the dialog
//   closes, whatever the outcome, all of it is forgotten; the icon (Fnd_Slct_Icon), the
//   window rectangle (Fnd_Slct_WindowGeometry, if the host set one) and Fnd_Slct_HideControls stay. If the
//   table declared is not the table passed here, a bug alert says so and the default
//   columns are used.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The table to choose a record from
//   $selection_t : Text : Empty, Current, All or a set name (optional, default Current)
//   $allowSearch_b : Boolean : Show a Find button? (optional, default False)
//   $allowNew_b : Boolean : Show a New button? (optional, default False)

// Returns:
//   $recordNumber_i : Integer : The chosen record's number; New record if the user clicked New;
//      No current record if the user cancelled

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - Forgets the declared columns, sort, search and text when the dialog closes
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $selection_t : Text; $allowSearch_b : Boolean; $allowNew_b : Boolean)->$recordNumber_i : Integer

var $numberOfParameters_i : Integer
var $records_es; $form_o : Object

Fnd_Slct_Init

$recordNumber_i:=No current record
$numberOfParameters_i:=Count parameters

If (($numberOfParameters_i=0) || (Is nil pointer($table_ptr)))
	Fnd_Gen_BugAlert("Fnd_Slct_Record"; "No table passed.")

Else
	If ((Fnd.Slct.tableNum#0) && (Fnd.Slct.tableNum#Table($table_ptr)))
		Fnd_Gen_BugAlert("Fnd_Slct_Record"; "The columns were declared for ["+Table name(Fnd.Slct.tableNum)+"] but the dialog is for ["+Table name(Table($table_ptr))+"]. The default columns are used.")
		Fnd_Slct_Table($table_ptr)  // Forgets the columns, sort and search fields
	End if

	$records_es:=Fnd_Slct_Source($table_ptr; $selection_t; ($numberOfParameters_i>=2))

	If ($records_es#Null)
		$form_o:=New object
		$form_o.tableNum:=Table($table_ptr)
		$form_o.allRecords:=$records_es  // Before any search
		$form_o.records:=$records_es  // What the listbox shows
		$form_o.currentItem:=Null
		$form_o.allowSearch:=$allowSearch_b
		$form_o.allowNew:=$allowNew_b
		$form_o.newRecord:=False

		Fnd_Slct_Dialog($form_o)

		Case of
			: ($form_o.newRecord)
				$recordNumber_i:=New record
			: ((OK=1) && ($form_o.currentItem#Null))
				$recordNumber_i:=Fnd_Slct_RecordNumber($table_ptr; $form_o.currentItem)
		End case
	End if
End if

Fnd_Slct_Reset
