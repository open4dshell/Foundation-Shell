//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsToListBox ()

// Host-only: reflects Fnd.out.lbox.columns (already updated by
//   Fnd_Out_ApplyViewOptions, from the View Options palette's checkbox
//   object method) onto the live Fnd_Out listbox - OBJECT SET VISIBLE for a
//   column that already existed, Fnd_Grid_InsertColumn for one just added -
//   updates Form.listBoxConfiguration.visibleColumns, and saves that
//   configuration immediately, the way Fnd_Out_OpenDialog otherwise only
//   does on window close.

// Must run with Form bound to the Fnd_Out list window's own form context -
//   that's what CALL FORM(Fnd.out.windowReference; ...) provides when the
//   palette's checkbox object method calls it, since the palette runs in
//   its own, different form context in the same process.

// Tells an already-listed column from one just added by Fnd_Out_ApplyViewOptions
//   via each column definition's own fo_inserted flag (set by Fnd_Grid_InsertColumn),
//   rather than a beforehand column count.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE()

var $columnNumber_i; $currentColumn_i : Integer
var $columns_c : Collection
var $columnDefinition_o : Object
var $objectName_t : Text

$columns_c:=Fnd.out.lbox.columns
$columnNumber_i:=LISTBOX Get number of columns(*; "Fnd_Out_ListBox")

For ($currentColumn_i; 0; $columns_c.length-1)

	$columnDefinition_o:=$columns_c[$currentColumn_i]

	If ($columnDefinition_o.fo_inserted)
		// Already on the listbox - just toggle its visibility.
		$objectName_t:=Fnd_Grid_ColumnObjectName($columnDefinition_o.fo_field)+"_Col"
		OBJECT SET VISIBLE(*; $objectName_t; $columnDefinition_o.fo_visible)

	Else
		// Newly checked - insert and configure it live.
		$columnNumber_i:=$columnNumber_i+1
		Fnd_Grid_InsertColumn($columnDefinition_o; $columnNumber_i)

	End if

End for

Fnd_Out_FillLastColumn

Form.listBoxConfiguration.visibleColumns:=$columns_c.query("fo_visible = :1"; True).extract("fo_field")

Fnd_Out_PrefWrite(Fnd.out.currentTable; Form.listBoxConfiguration)
