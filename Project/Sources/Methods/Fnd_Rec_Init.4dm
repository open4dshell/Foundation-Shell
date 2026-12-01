//%attributes = {"invisible":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_Init

// Builds Fnd.Rec, the per-process state used by the Fnd_Rec routines (the session-wide
//   Storage.Fnd.Rec only records that the strings are localised).
// Designed to be called at the beginning of any Protected routines to make sure
//   the necessary variables are initialized.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on August 20, 2003
// Modified by Dave Batton on Feb 4, 2004
//   Updated to version 4.0.2.
// Modified by Dave Batton on May 30, 2004
//   Updated the version number to 4.0.3.
//   Removed the check for the Localization component.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Rec_Info method.
// Modified by Dave Batton on Dec 5, 2005
//   Added support for the new Modify routines.
//   Added a test for the Dialogs component.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $firstTime_b : Boolean

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Rec=Null) || (Not(Bool(Storage.Fnd.Rec.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Rec=Null)
			Storage.Fnd.Rec:=New shared object
		End if 
		Use (Storage.Fnd.Rec)
			$firstTime_b:=Not(Bool(Storage.Fnd.Rec.Initialized))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Rec.Initialized:=True
		End use 
	End use 
	If ($firstTime_b)
		Fnd_Rec_Localize
	End if 
End if 

If (Fnd.Rec=Null)  // So we only do this once per process.
	Fnd.Rec:=New object
	Fnd.Rec.Table_ptr:=Fnd_Gen_CurrentTable
	Fnd.Rec.Field_ptr:=Null  // A nil pointer is held as Null on an object.
	Fnd.Rec.Value_t:=""
	Fnd.Rec.Formula_t:=""
	Fnd.Rec.EditorButtonLabel_t:=Fnd_Gen_GetString("Fnd_Rec"; "ModEditorButton")
	Fnd.Rec.EditorButtonMethod_t:=""
	Fnd.Rec.TableName_t:=""
	Fnd.Rec.FieldName_t:=""
	Fnd.Rec.FieldIndex_i:=0  // The dialog's choices, 0-based, copied here when it closes.
	Fnd.Rec.ValueIndex_i:=0
	
	Fnd.Rec.Fields_c:=New collection
	Fnd.Rec.FieldNames_c:=New collection
	Fnd.Rec.FieldTypes_c:=New collection
	Fnd.Rec.Values_c:=New collection(Fnd_Gen_GetString("Fnd_Rec"; "ModTrue"); Fnd_Gen_GetString("Fnd_Rec"; "ModFalse"))
End if 
