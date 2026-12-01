//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ManageRefresh

// Rebuilds the Manage Layouts dialog's rows (Form.rows, from Fnd_Out_ManageGather),
//   shows the "No saved layouts." line when there are none and disables Delete,
//   as nothing is ticked. Call it from the form's own process, with the dialog open.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-16
// ----------------------------------------------------

Form.rows:=Fnd_Out_ManageGather()
Form.lastTickRow:=Null

OBJECT SET VISIBLE(*; "text_empty"; (Form.rows.length=0))
OBJECT SET ENABLED(*; "btn_delete"; False)
