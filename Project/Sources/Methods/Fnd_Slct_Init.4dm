//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Init

// Prepares the Fnd_Slct module for this process. Every Fnd_Slct method calls it first.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// Wayne Stewart (Claude), 2026-12-15 - The pending column definition replaces the per-table fields
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

If (Fnd.Slct=Null)
	Fnd.Slct:=New object
	Fnd.Slct.tableNum:=0  // The table the pending column definition is for. See Fnd_Slct_Table
	Fnd.Slct.columns:=New collection  // The pending columns: {field; given}. See Fnd_Slct_AddField
	Fnd.Slct.sort:=New collection  // The opening sort: column numbers, negative for descending. See Fnd_Slct_Sort
	Fnd.Slct.searchFields:=New collection  // The fields the search box looks in. See Fnd_Slct_AddSearchField
	Fnd.Slct.searchHint:=""
	Fnd.Slct.searchTooltip:=""
	Fnd.Slct.icon:="Fnd_Dlg_OSX_NoteIcon"
	Fnd.Slct.text1:=""
	Fnd.Slct.text2:=""
	Fnd.Slct.hideControls:=True
	Fnd.Slct.geometry:=Null  // The window's last position, or the one the host asked for
End if
