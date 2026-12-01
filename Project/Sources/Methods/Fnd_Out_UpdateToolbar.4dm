//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_UpdateToolbar

// Enables and disables the toolbar buttons based on whether or not
//   the window is frontmost, the selection of records, and the highlighted
//   records.

// Method Type: Private

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Apr 25, 2005
// Mod by Wayne Stewart, (2022-04-21) - Rewrite
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Gen_Trace

var $noSelection_b; $noUserSet_b : Boolean
var $recordsInSelection_i; $highlightedRecords_i; $recordsInTable_i : Integer
var $recordsInSelection_t; $highlightedRecords_t; $recordsInTable_t : Text

$recordsInSelection_i:=Form.listData.length
$highlightedRecords_i:=Form.selectedItems.length
$recordsInTable_i:=ds[Table name(Form.tableNum)].all().length

If ($recordsInSelection_i=0)
	$noSelection_b:=True
	$noUserSet_b:=True
Else 
	$noSelection_b:=False
	If ($highlightedRecords_i=0)
		$noUserSet_b:=True
	Else 
		$noUserSet_b:=False
	End if 
End if 

// Set the output buttons.
Fnd_Tlbr_Button_Enabled("New"; True)  // The input form disabled these three if it was shown in this window
Fnd_Tlbr_Button_Enabled("Delete"; ($noUserSet_b=False))
Fnd_Tlbr_Button_Enabled("ShowAll"; True)
Fnd_Tlbr_Button_Enabled("Find"; True)
Fnd_Tlbr_Button_Enabled("Sort"; ($noSelection_b=False))
Fnd_Tlbr_Button_Enabled("Print"; ($noSelection_b=False))

// Update the status message under the toolbar.
$highlightedRecords_t:=String($highlightedRecords_i; "###,###,###,##0")
$recordsInSelection_t:=String($recordsInSelection_i; "###,###,###,##0")
$recordsInTable_t:=String($recordsInTable_i; "###,###,###,##0")

Fnd_Tlbr_StatusMessage(Fnd_Loc_GetString("Fnd_IO"; "SelectionDescription"; \
$highlightedRecords_t; \
$recordsInSelection_t; \
$recordsInTable_t))

