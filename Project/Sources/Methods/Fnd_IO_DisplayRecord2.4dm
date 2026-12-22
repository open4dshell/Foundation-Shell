//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_DisplayRecord2 (->table; record number{; calling process{; ShowLockedMessage}} | options)

// Called from Fnd_IO_DisplayRecord to display an input form in a new window.
//   If a calling process number is passed ($3) then that process is called if
//   the record is saved.  In this case, Fnd_IO_AddRecordNumber_i will
//   contain the record number of the modified record.
//   Either pass the parameters one after another (a table pointer first), or pass one object
//   holding them all.

// Access: Private

// Parameters: 
//   $first_v : Variant : A pointer to the table to display, or an object
//   $recordNumber_i : Longint : Record number (pointer form only)
//   $inCallingProcess_i : Longint : Number of the calling process (optional, pointer form only)
//   $inShowLockedMessage_b : Boolean : Show Locked Message (optional, pointer form only)
//
//   Properties of the object form:
//     tableNumber : Longint : Number of the table to display (never a pointer)
//     recordNumber : Longint : Record number
//     callingProcess : Longint : Number of the calling process (optional, -1 if absent)
//     showLockedMessage : Boolean : Show Locked Message (optional)
//     listWindow : Longint : Window of the Fnd_Out list to notify after a save (optional, 0 for none)
//     addMultiple : Boolean : Add another record after each new one (optional)

// Returns: Nothing

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on Feb 17, 2004
//   Moved the INPUT FORM command so it gets called after the developer hook.
// Modified by Dave Batton on Dec 11, 2004
//   The input window now remembers its position.
// Modified by Dave Batton on Jan 6, 2005
//   Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b.
//   Modified so multiple new records will be added if Fnd_IO_AddMultipleRecords_b is True.
//   Changed a call to Fnd_Rec_Alert to Fnd_Dlg_Alert.
// Modified by Dave Batton on Feb 23, 2005
//   Added additional support for the Grid component.
// Modified by Dave Batton on Feb 27, 2005
//   Made a change to fix a problem with the named selection we pass from the calling process.
//   We no longer use the output form's selection if we're adding a new record.
// Modified by Dave Batton on Apr 22, 2005
//   This method will now display the record even if it's in read-only mode.
//   Updated to use the new Fnd_Wnd methods.
// Modified by Dave Batton on Oct 3, 2005
//   Added support for the Wayne Stewart's LBSF component.
// [1] Added by: John Craig (12/14/09)
// Mod by Wayne Stewart, (2022-04-22) - Removed Fnd_Grid and LBSF code
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-15 - checks the input form exists after the hook, which may set its name
// Wayne Stewart, 2026-12-16 - the form check finds the form again when compiled
// Wayne Stewart, 2026-12-22 - shows the form object set with Fnd_IO_InputFormName, when there is one
// ----------------------------------------------------

#DECLARE($first_v : Variant; $recordNumber_i : Integer; $inCallingProcess_i : Integer; $inShowLockedMessage_b : Boolean)

var $callingProcess_i; $numberOfParameters_i; $listWindow_i : Integer
var $showLockedGiven_b; $showLocked_b; $addMultipleGiven_b; $addMultiple_b : Boolean
var $pointerTableDisplay_ptr : Pointer
var $options_o : Object
// [1]
var $windowTitle_t; $windowPrefName_t : Text
ARRAY TEXT($formNames_at; 0)

$numberOfParameters_i:=Count parameters

// Both call forms are normalised into the locals below; the rest of the method does not care which was used.
If (($numberOfParameters_i>=1) && (Value type($first_v)=Is object))
	$options_o:=$first_v
	$pointerTableDisplay_ptr:=Table(Num($options_o.tableNumber))
	$recordNumber_i:=Num($options_o.recordNumber)
	
	If ($options_o.callingProcess#Null)
		$callingProcess_i:=Num($options_o.callingProcess)
	Else 
		$callingProcess_i:=-1
	End if 
	
	$showLockedGiven_b:=($options_o.showLockedMessage#Null)
	$showLocked_b:=Bool($options_o.showLockedMessage)
	$listWindow_i:=Num($options_o.listWindow)
	$addMultipleGiven_b:=($options_o.addMultiple#Null)
	$addMultiple_b:=Bool($options_o.addMultiple)
	
Else 
	If (($numberOfParameters_i>=1) && (Value type($first_v)=Is pointer))
		$pointerTableDisplay_ptr:=$first_v
	End if 
	
	If ($numberOfParameters_i>=3)
		$callingProcess_i:=$inCallingProcess_i
	Else 
		$callingProcess_i:=-1
	End if 
	
	$showLockedGiven_b:=($numberOfParameters_i>=4)
	$showLocked_b:=$inShowLockedMessage_b
End if 

Fnd_Gen_CurrentTable($pointerTableDisplay_ptr)  // Set the current table for this process.

Fnd_IO_Init

If ($showLockedGiven_b)  // [1]
	Fnd.IO.ShowLockedMessage_b:=$showLocked_b  // [1]
End if   // [1]

Fnd.IO.listWindow:=$listWindow_i

// Set after Fnd_IO_Init, which sets the default.
If ($addMultipleGiven_b)
	Fnd.IO.AddMultipleRecords_b:=$addMultiple_b
End if 

// The first thing we want to do is get the named selection from the calling
//   process (see Fnd_IO_DisplayRecord) so it can stop waiting for us.
If ((Fnd.IO.DisplayNavButtons_b) & ($recordNumber_i#New record))  // This stuff is only needed to display the navigation buttons.
	USE NAMED SELECTION("<>Fnd_IO_PassSelection")
End if 
Use (Storage.Fnd.IO)
	Storage.Fnd.IO.passSelectionReceived:=True  // DB050227 - Moved this outside of the If statement.
End use 

Fnd_Gen_CurrentFormType(Fnd_Gen_InputForm)

Fnd_Gen_MenuBar  // Install the menu bar for the current process

Fnd_Wnd_SendCloseRequests  // Send close window requests to this process.

$windowTitle_t:=Fnd_IO_GetWindowTitle(Fnd_Gen_CurrentTable; $recordNumber_i)

Fnd_Wnd_Title($windowTitle_t)  // DB050422 - Changed from Fnd_Wnd_SetTitle.
Fnd_Wnd_Position(Fnd_Wnd_StackedOnWindow)  // DB050422 - Changed from Fnd_Wnd_SetPosition.
Fnd_Wnd_Type(Regular window)  // DB050422 - Changed from Fnd_Wnd_SetType.
Fnd_Wnd_CloseBox(True)  // DB050422 - Changed from Fnd_Wnd_SetCloseBox.

$windowPrefName_t:="Fnd_IO: "+Table name(Fnd_Gen_CurrentTable)+" Detail"  // I intentionally didn't use the VS table name and didn't localize.
Fnd_Wnd_UseSavedPosition($windowPrefName_t)  // DB041210 - Added

// Find the record now, so it's available to the hook.
If (Not(Fnd.IO.DisplayNavButtons_b))  // DB040920
	If ($recordNumber_i#New record)
		GOTO RECORD(Fnd_Gen_CurrentTable->; $recordNumber_i)
	End if 
End if 

If (Fnd_Shell_DoesMethodExist("Fnd_Hook_IO_DisplayRecord")=1)
	EXECUTE METHOD("Fnd_Hook_IO_DisplayRecord"; *)  // The developer hook. Put here so the developer can override window settings.
End if 

// The hook may have changed the form name, so the form is checked only now.
// The table must come from a local pointer: compiled, 4D 20 R10 finds no forms
//   when FORM GET NAMES is given a method's result (Fnd_Gen_CurrentTable->).
$pointerTableDisplay_ptr:=Fnd_Gen_CurrentTable
// A form object set by the hook is shown as it is.
If (Fnd.IO.InputForm_o=Null)
	FORM GET NAMES($pointerTableDisplay_ptr->; $formNames_at; Fnd.IO.InputFormName_t; *)
Else 
	ARRAY TEXT($formNames_at; 1)
	$formNames_at{1}:=Fnd.IO.InputFormName_t
End if 

If (Size of array($formNames_at)=0)
	Fnd_Gen_BugAlert("Fnd_IO_DisplayRecord"; "Table ["+Table name(Fnd_Gen_CurrentTable)+"] has no form named \""+Fnd.IO.InputFormName_t+"\".")
	
Else 
	// Set the default form. A form object is always shown with DIALOG, which does not need it.
	FORM SET INPUT(Fnd_Gen_CurrentTable->; Fnd.IO.InputFormName_t)
	
	Fnd_Wnd_OpenFormWindow(Fnd_Gen_CurrentTable; Fnd_IO_InputFormShown)
	Fnd_Menu_Window_Add
	
	If ($recordNumber_i=New record)
		Repeat   // DB050124 - Added this loop.
			If (Fnd_IO_UseDialog(Fnd_Gen_CurrentTable; Fnd.IO.InputFormName_t))
				Fnd_IO_RecordDialog(Fnd_Gen_CurrentTable; True)
			Else 
				ADD RECORD(Fnd_Gen_CurrentTable->; *)
			End if 
			If (OK=1)  // DB050124 - Moved this into the loop.
				If (Fnd.IO.listWindow#0)
					Fnd_IO_NotifyList(Fnd_Gen_CurrentTable)
				Else 
					Fnd_IO_RecordEdited(Fnd_Gen_CurrentTable; $callingProcess_i)
				End if 
			End if 
		Until ((OK=0) | (Not(Fnd.IO.AddMultipleRecords_b)))
	Else 
		If (Records in selection(Fnd_Gen_CurrentTable->)=0)
			Fnd_Wnd_Position(Fnd_Wnd_MacOSXSheet)  // DB05006 - Added ` DB050422 - Changed from Fnd_Wnd_SetPosition.
			Fnd_Dlg_Alert(Fnd_Loc_GetString("Fnd_Rec"; "RecordNotFound"))  // DB05006 - Changed from Fnd_Rec_Alert to Fnd_Dlg_Alert
			OK:=0  // To avoid the call process below.
		Else 
			If ((Locked(Fnd_Gen_CurrentTable->)) | (Read only state(Fnd_Gen_CurrentTable->)))  // DB050422 - Added read-only check.
				Fnd_IO_InputFormDialog(Fnd_Gen_CurrentTable)
			Else 
				If (Fnd_IO_UseDialog(Fnd_Gen_CurrentTable; Fnd.IO.InputFormName_t))
					Fnd_IO_RecordDialog(Fnd_Gen_CurrentTable; False)
				Else 
					MODIFY RECORD(Fnd_Gen_CurrentTable->; *)
				End if 
				If (OK=1)  // DB050124 - Moved this too.
					If (Fnd.IO.listWindow#0)
						Fnd_IO_NotifyList(Fnd_Gen_CurrentTable)
					Else 
						Fnd_IO_RecordEdited(Fnd_Gen_CurrentTable; $callingProcess_i)
					End if 
				End if 
			End if 
		End if 
	End if 
	
	Fnd.IO.ShowLockedMessage_b:=True  // [1]
	
	Fnd_Menu_Window_Remove
	Fnd_Pref_SetWindow($windowPrefName_t)  // DB041210 - Added
	CLOSE WINDOW
End if 
