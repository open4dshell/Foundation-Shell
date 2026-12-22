//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ListBoxMethod

// The object method of an included listbox. Call it, alone, from the listbox's object
//   method. A double-click opens the row; the list's
//   buttons follow the highlighted rows; a header click sorts on that column; an
//   Option-click (Alt-click) on a header shows the filter panel over it; a changed cell
//   is saved as it is left (Fnd_Incl_CellChanged); the user's sort, column widths and
//   column order are kept for the next record. Fnd_Incl_Attach turns these events on,
//   whatever the form's JSON lists.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-21 - Ignores the column events Foundation's own layout fires
// ----------------------------------------------------

#DECLARE()

var $list_t; $direction_t : Text
var $state_o; $event_o; $column_o; $clicked_o : Object

Fnd_Incl_Init

$list_t:=String(Form.list)  // In the list's subform, Form is the list's state
$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	$event_o:=FORM Event

	Case of
		: ($event_o.code=On Double Clicked)
			If ((Num($event_o.row)>0) && (Num($event_o.row)<=$state_o.records.length))  // Not below the last row
				If ($state_o.editing#Null)  // A double-click can come while a cell is being typed into: that entry ends first
					GOTO OBJECT(*; "")
				End if
				Fnd_Incl_OpenRow($list_t; $state_o.records[$event_o.row-1])
			End if

		: ($event_o.code=On Selection Change)
			Fnd_Incl_UpdateButtons($list_t)

		: (($event_o.code=On Header Click) && (Macintosh option down))  // Also the Alt key on Windows
			Fnd_Incl_FilterShow($list_t; $event_o.columnName)

		: ($event_o.code=On Header Click)
			// The listbox does not sort itself: the list sorts its rows, so the order and the
			//   arrow carry to the next record. A first click on a column sorts it ascending,
			//   the next on the same column reverses it.
			For each ($column_o; $state_o.columns)
				If (Fnd_Grid_ColumnName($list_t; $column_o.fo_field)=$event_o.columnName)
					$clicked_o:=$column_o
				End if
			End for each

			If ($clicked_o#Null)
				If ($state_o.sortBy=($clicked_o.fo_field+" asc"))
					$direction_t:=" desc"
				Else
					$direction_t:=" asc"
				End if

				$state_o.sortBy:=$clicked_o.fo_field+$direction_t
				Fnd_Incl_Load($list_t)
				Fnd_Incl_LayoutSave($list_t)
			End if

		: ($event_o.code=On Before Data Entry)
			// The value before typing, for onCellChange and to put back if it refuses
			For each ($column_o; $state_o.columns)
				If (Fnd_Grid_ColumnName($list_t; $column_o.fo_field)=$event_o.columnName)
					$clicked_o:=$column_o
				End if
			End for each
			If (($clicked_o#Null) && (Num($event_o.row)>0) && (Num($event_o.row)<=$state_o.records.length))
				$state_o.editing:=New object("row"; $event_o.row; "attribute"; $clicked_o.fo_field; "oldValue"; $state_o.records[$event_o.row-1][$clicked_o.fo_field])
			End if

		: ($event_o.code=On Data Change)
			Fnd_Incl_CellChanged($list_t; Num($event_o.row); String($event_o.columnName))

		: ((($event_o.code=On Column Resize) | ($event_o.code=On Column Moved)) & Bool($state_o.layingOut))
			// Fired by Fnd_Incl_FillLastColumn's own LISTBOX SET COLUMN WIDTH, not by the user

		: (($event_o.code=On Column Resize) | ($event_o.code=On Column Moved))
			Fnd_Incl_ReadLayout($list_t; Choose($event_o.code=On Column Resize; String($event_o.columnName); ""))

	End case
End if
