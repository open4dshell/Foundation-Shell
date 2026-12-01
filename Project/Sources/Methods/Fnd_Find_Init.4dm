//%attributes = {"invisible":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_Init

// Builds Fnd.Find, the per-process state used by the Fnd_Find routines (the session-wide
//   Storage.Fnd.Find only records that the strings are localised).
//   Fnd_Find_Display discards Fnd.Find when it finishes, so the next use starts afresh.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 14, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
// Modified by Dave Batton on May 30, 2004
//   Updated the version to 4.0.3.
//   Removed the component check for "Fnd_Loc".
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Find_Info method.
// Modified by Dave Batton on Jan 15, 2005
//   Moved the window setting commands from the Fnd_Find_Display method to here
//      so they can be overridden by the developer.
// Modified by Dave Batton on May 28, 2005
//   Updated to use the new Fnd_Wnd methods.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $firstTime_b : Boolean

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Find=Null) || (Not(Bool(Storage.Fnd.Find.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Find=Null)
			Storage.Fnd.Find:=New shared object
		End if 
		Use (Storage.Fnd.Find)
			$firstTime_b:=Not(Bool(Storage.Fnd.Find.Initialized))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Find.Initialized:=True
		End use 
	End use 
	If ($firstTime_b)
		Fnd_Find_Localize
	End if 
End if 


If (Fnd.Find=Null)  // So we only do this once per process.
	Fnd.Find:=New object
	Fnd.Find.Table_ptr:=Fnd_Gen_CurrentTable
	Fnd.Find.Field_ptr:=Null  // A nil pointer is held as Null on an object.
	Fnd.Find.Label_t:=""
	Fnd.Find.SearchString_t:=""
	Fnd.Find.FieldName_t:=""
	Fnd.Find.TableName_t:=""
	Fnd.Find.EditorButtonLabel_t:=Fnd_Gen_GetString("Fnd_Find"; "EditorButton")
	Fnd.Find.EditorButtonMethod_t:=""
	Fnd.Find.FieldIndex_i:=0  // The dialog's choices, 0-based, copied here when it closes.
	Fnd.Find.OperatorIndex_i:=0
	
	Fnd.Find.FieldNames_c:=New collection
	Fnd.Find.Fields_c:=New collection
	Fnd.Find.FieldTypes_c:=New collection
	Fnd.Find.MethodNames_c:=New collection
	Fnd.Find.OperatorStrs_c:=New collection
	Fnd.Find.OperatorCodes_c:=New collection
	
	// DB050115 - Moved these routines here from the Fnd_Find_Display method.
	Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB050528 - Changed from Fnd_Wnd_SetPosition.
	Fnd_Wnd_Type(Movable form dialog box)  // DB050528 - Changed from Fnd_Wnd_SetType.
	Fnd_Wnd_Title(Fnd_Gen_GetString("Fnd_Find"; "WindowTitle"))  // DB050528 - Changed from Fnd_Wnd_SetTitle.
End if 
