//%attributes = {"invisible":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_Init

// Initializes both the process and interprocess variables used
//   by the Fnd_IO routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 28, 2003
// Modified by Dave Batton on Jan 29, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
//   This routine now recognizes if it's being run on 4D Server, and 
//   doesn't do things that aren't needed for that environment.
// Modified by Dave Batton on May 23, 2004
//   Updated the version number to 4.0.3.
// Modified by Dave Batton on Sep 9, 2004
//   Added initialization of the new <>Fnd_IO_MultiWindow_b variable.
//   Added initialization of the new <>Fnd_IO_DisplayNavButtons_b variable.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_IO_Info method.
// Modified by Dave Batton on Jan 6, 2005
//   Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b.
//   Added the new Fnd_IO_ToolbarStyleName_t variable.
//   Added initialization of the new Fnd_IO_AddMultipleRecords_b variable.
//   Changed <>Fnd_IO_MultiWindow_b to a process variable.
// Modified by Dave Batton on Feb 7, 2007
//   Now initializes the  new Fnd_IO_AddTableNumber_i variable.
//[1] Added by: John Craig (12/14/09)
// Modified by Wayne Stewart, 2018-04-16 - Remove multiple calls to Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

var $firstTime_b : Boolean

If ((Storage.Fnd.IO=Null) || (Not(Bool(Storage.Fnd.IO.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.IO=Null)
			Storage.Fnd.IO:=New shared object("passSelectionReceived"; False)
		End if 
		Use (Storage.Fnd.IO)
			$firstTime_b:=Not(Bool(Storage.Fnd.IO.Initialized))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.IO.Initialized:=True
		End use 
	End use 
	If ($firstTime_b)
		Fnd_IO_Localize
	End if 
End if 

If (Fnd.IO=Null)  // So we only do this once per process.
	Compiler_Fnd_IO2  // Declares the two process variables below, for the compiler
	Fnd.IO:=New object

	Fnd.IO.InputFormName_t:="Input"
	Fnd.IO.InputForm_o:=Null  // Shown in place of the named form when set (Fnd_IO_InputFormName)
	Fnd.IO.OutputFormName_t:="Output"
	Fnd.IO.IconGroupName_t:=""  // DB050106 - Needs to be blank.
	Fnd.IO.DisplayNavButtons_b:=True  // DB040929, DB050106
	Fnd.IO.AddMultipleRecords_b:=False  // DB050124
	Fnd.IO.MultiWindow_b:=True  // DB050223 - Changed to a process variable.
	Fnd.IO.ShowLockedMessage_b:=True  //[1] Added by: John Craig (12/14/09)
	Fnd.IO.HighlightedRecords_t:=""  //[1] Added by: John Craig (8/24/09)
	Fnd.IO.RecordsInSelection_t:=""
	Fnd.IO.RecordsInTable_t:=""

	// These two stay process variables: Fnd_IO_RecordEdited sends them to another process with
	//   VARIABLE TO VARIABLE, which cannot write into an object member.
	Fnd_IO_AddTableNumber_i:=0  // DB070207 - Added for use in Fnd_IO_RecordEdited.
	Fnd_IO_AddRecordNumber_i:=No current record
End if
