//%attributes = {"invisible":true,"folder":"Fnd_Sort","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Sort_Init

// Builds Fnd.Sort, the per-process state used by the Fnd_Sort routines (the session-wide
//   Storage.Fnd.Sort only records that the strings are localised).

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 14, 2003
// Modified by Dave Batton on Feb 4, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
// Modified by Dave Batton on May 21, 2004
//   Updated the version number to 4.0.3.
//   Added initialization for the new Fnd_Sort_Direction_i setting.
//   Removed the check for the Localization component.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Sort_Info method.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $firstTime_b : Boolean
var $nil_ptr : Pointer
Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Sort=Null) || (Not(Bool(Storage.Fnd.Sort.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Sort=Null)
			Storage.Fnd.Sort:=New shared object
		End if 
		Use (Storage.Fnd.Sort)
			$firstTime_b:=Not(Bool(Storage.Fnd.Sort.Initialized))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Sort.Initialized:=True
		End use 
	End use 
	If ($firstTime_b)
		Fnd_Sort_Localize
	End if 
End if 


If (Fnd.Sort=Null)  // So we only do this once per process.
	Fnd.Sort:=New object
	Fnd.Sort.Table_ptr:=Fnd_Gen_CurrentTable
	Fnd.Sort.Field_ptr:=$nil_ptr
	Fnd.Sort.SelectedField_ptr:=$nil_ptr  // We want to leave this Nil.
	Fnd.Sort.Label_t:=""
	Fnd.Sort.TableName_t:=""
	
	Fnd.Sort.FieldNames_c:=New collection
	Fnd.Sort.Fields_c:=New collection
	Fnd.Sort.FieldTypes_c:=New collection
	Fnd.Sort.MethodNames_c:=New collection
	
	Fnd.Sort.Direction_i:=0  // DB041108 - Now has no default. Ascending=1, Descending=-1
End if 
