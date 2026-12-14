//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_ListBoxMethod

// The object method of the Select listbox. A double-click chooses the row; the buttons
//   follow the highlighted row; a header click sorts on that column, ascending and then
//   descending; a resized or moved column is remembered for the layout.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

var $event_o; $column_o; $clicked_o : Object
var $direction_t : Text

$event_o:=FORM Event

Case of
	: ($event_o.code=On Double Clicked)
		If ((Num($event_o.row)>0) && (Num($event_o.row)<=Form.records.length))  // Not below the last row
			Form.currentItem:=Form.records[$event_o.row-1]
			ACCEPT
		End if

	: ($event_o.code=On Selection Change)
		Fnd_Slct_UpdateButtons

	: ($event_o.code=On Header Click)
		For each ($column_o; Form.columns)
			If (Fnd_Incl_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List")=$event_o.columnName)
				$clicked_o:=$column_o
			End if
		End for each

		If ($clicked_o#Null)
			If (Form.sortBy=($clicked_o.fo_field+" asc"))
				$direction_t:=" desc"
			Else
				$direction_t:=" asc"
			End if
			Form.sortBy:=($clicked_o.fo_field+$direction_t)
			Fnd_Slct_Refresh
		End if

	: (($event_o.code=On Column Resize) | ($event_o.code=On Column Moved))
		Fnd_Slct_ReadLayout(Choose($event_o.code=On Column Resize; String($event_o.columnName); ""))
End case
