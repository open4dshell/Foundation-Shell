//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_DisplayRecord3 (record number)

// Similar to Fnd_IO_DisplayRecord2, but assumes we're displaying the record
//   in the current process rather than in a new one.

// Called from Fnd_IO_DisplayRecord.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Feb 20, 2004
// Modified by Dave Batton on Dec 10, 2004
//   We now save and restore the output window title here.
//   The last record viewed by the user is now highlighted in the output list.
// Modified by Dave Batton on Jan 25, 2005
//   Modified so multiple new records will be added if Fnd_IO_AddMultipleRecords_b is True.
// Modified by Dave Batton on Feb 23, 2005
//   Added additional support for the Grid component.
//   Now updates the Window menu after returning from the input form.
// Modified by Dave Batton on Apr 22, 2005
//   This method will now display the record even if it's in read-only mode.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-22 - shows the form object set with Fnd_IO_InputFormName, when there is one
// ----------------------------------------------------

#DECLARE($recordNumber_i : Integer)

var $windowTitle_t : Text
var $wasInDialog_b : Boolean
var $added_c : Collection
var $added_i : Integer

$added_c:=New collection  // The records added here, for the Fnd_Out list

$wasInDialog_b:=Bool(Fnd.IO.inRecordDialog_b)  // True when a DIALOG form in this process is opening this one


Fnd_Gen_CurrentFormType(Fnd_Gen_InputForm)

Fnd_Gen_MenuBar  // Update the menu bar.

$windowTitle_t:=Get window title  // DB041210 - So we can restore it.
SET WINDOW TITLE(Fnd_IO_GetWindowTitle(Fnd_Gen_CurrentTable; $recordNumber_i))


// The developer hook. Note that you can't set the form in the
//   hook - it's too late.  Set it in Fnd_Hook_IO_DisplayTable.
If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_DisplayRecord")=1)
	EXECUTE METHOD("Fnd_Hook_IO_DisplayRecord"; *)
End if 

CREATE EMPTY SET(Fnd_Gen_CurrentTable->; "Fnd_IO_HighlightSet")

If ($recordNumber_i=New record)
	CREATE SET(Fnd_Gen_CurrentTable->; "Fnd_IO_OriginalSet")
	Repeat   // DB050124 - Added this loop.
		If (Fnd_IO_UseDialog(Fnd_Gen_CurrentTable; Fnd.IO.InputFormName_t))
			Fnd_IO_RecordDialog(Fnd_Gen_CurrentTable; True)
		Else 
			Fnd.IO.inRecordDialog_b:=False  // This form keeps its buttons' standard actions, whatever opened it
			ADD RECORD(Fnd_Gen_CurrentTable->; *)
			Fnd.IO.inRecordDialog_b:=$wasInDialog_b
		End if 
		If (OK=1)
			$added_c.push(Record number(Fnd_Gen_CurrentTable->))
		End if 
		ADD TO SET(Fnd_Gen_CurrentTable->; "Fnd_IO_OriginalSet")
		ADD TO SET(Fnd_Gen_CurrentTable->; "Fnd_IO_HighlightSet")
	Until ((OK=0) | (Not(Bool(Fnd.IO.AddMultipleRecords_b))))
	USE SET("Fnd_IO_OriginalSet")
	CLEAR SET("Fnd_IO_OriginalSet")
Else 
	If ((Locked(Fnd_Gen_CurrentTable->)) | (Read only state(Fnd_Gen_CurrentTable->)))  // DB050422 - Added this to display locked records.
		Fnd_IO_InputFormDialog(Fnd_Gen_CurrentTable)
	Else 
		If (Fnd_IO_UseDialog(Fnd_Gen_CurrentTable; Fnd.IO.InputFormName_t))
			Fnd_IO_RecordDialog(Fnd_Gen_CurrentTable; False)
		Else 
			Fnd.IO.inRecordDialog_b:=False
			MODIFY RECORD(Fnd_Gen_CurrentTable->; *)
			Fnd.IO.inRecordDialog_b:=$wasInDialog_b
		End if 
		ADD TO SET(Fnd_Gen_CurrentTable->; "Fnd_IO_HighlightSet")
	End if 
End if 

SET WINDOW TITLE($windowTitle_t)  // DB041210 - Added
Fnd_Menu_Window_Add  // DB050223 - Added

HIGHLIGHT RECORDS("Fnd_IO_HighlightSet")
CLEAR SET("Fnd_IO_HighlightSet")

// A classic output form puts itself back in On Header (Fnd_IO_OutputFormMethod). The Fnd_Out
//   listbox has no such event: left at Input, the next double-click would open a new process,
//   the View Options palette would stay hidden, and New, Show All and Find would stay disabled.
If ((Fnd_Out_Active) && (Form.listData#Null))
	Fnd_Gen_CurrentFormType(Fnd_Gen_OutputForm)
	Fnd_Gen_MenuBar
	Fnd_Out_Update  // Redraws the rows too: MODIFY RECORD redrew the list on the way back, a form shown with DIALOG does not
	
	// The sets above serve a classic output form. The Fnd_Out list shows its own entity selection,
	//   so each new record is added to it here, as an outside call does for a record added in its own window.
	For each ($added_i; $added_c)
		Fnd_Rec_AddToSelection($added_i)
	End for each 
End if 
