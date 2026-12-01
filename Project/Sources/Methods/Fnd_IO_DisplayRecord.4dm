//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_DisplayRecord ({->table{; record number}{; ShowLockedMessage}} | {options})

// Displays the specified record of the table in a new process.  If no table is passed, then the
//   current form's table is used (if available).  If no record number is passed, then the current
//   record will be displayed.  Pass 4D's New record constant to create a new record.
//   Either pass the parameters one after another (a table pointer first), or pass one object
//   holding them. Every property of the object is optional and behaves as the omitted
//   parameter does.

// Access: Shared

// Parameters:
//   $first_v : Variant : Pointer to the record's table, or an object (optional)
//   $inRecordNumber_i : Longint : Record number (optional, pointer form only)
//   $inShowlockedmessage_b : Boolean : Show Locked Message (optional, pointer form only)
//
//   Properties of the object form:
//     tableNumber : Longint : Number of the record's table (never a pointer)
//     recordNumber : Longint : Record number
//     showLockedMessage : Boolean : Show Locked Message
//     listWindow : Longint : Window of the Fnd_Out list to tell about each save, 0 for none

// Returns: Process number of the (new?) process displaying the record.

// Created by Dave Batton on May 2, 2003
//   No longer does anything (including cause errors) if the pointer is nil.
// Modified by Dave Batton on Sep 21, 2004
//   Made a bunch of modifications so we can pass a named selection
//   to the new process that displays the input form.
// Modified by Dave Batton on Jan 6, 2005
//   Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b.
//   Changed <>Fnd_IO_MultiWindow_b to a process variable.
// Modified by Dave Batton on Feb 27, 2005
//   We now must always create a set containing the current selection since we don't
//      know whether or not the receiving process will want it.
//   New records are now given a unique name so we can create more than one at a time.
// Modified by Dave Batton on Dec 29, 2005
//   We no longer bother setting up a named selection if the input form is already open.
// [1] Added by: John Craig (12/14/09) - ShowLockedMessage
// Modified by Doug Hall (02/07/2023) to return the process number of the displayed record.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------
#DECLARE($first_v : Variant; $inRecordNumber_i : Integer; $inShowlockedmessage_b : Boolean)->$displayResult_i : Integer

C_LONGINT($processNumber_i)  // JDH 20230207
var $table_ptr : Pointer
var $recordNumber_i; $timeout_i; $listWindow_i; $numberOfParameters_i : Integer
var $recordNumberGiven_b; $showLockedGiven_b; $showLocked_b : Boolean
var $options_o : Object
// [1]
var $processName_t : Text
var $ignore_b : Boolean
ARRAY TEXT($formNames_at; 0)
$processNumber_i:=0  // default

Fnd_IO_Init

$numberOfParameters_i:=Count parameters

// Both call forms are normalised into the locals below; the rest of the method does not care which was used.
If (($numberOfParameters_i>=1) && (Value type($first_v)=Is object))
	$options_o:=$first_v
	
	If ($options_o.tableNumber#Null)
		$table_ptr:=Table(Num($options_o.tableNumber))
	Else 
		$table_ptr:=Current form table
	End if 
	
	$recordNumberGiven_b:=($options_o.recordNumber#Null)
	$recordNumber_i:=Num($options_o.recordNumber)
	$showLockedGiven_b:=($options_o.showLockedMessage#Null)
	$showLocked_b:=Bool($options_o.showLockedMessage)
	$listWindow_i:=Num($options_o.listWindow)
	
Else 
	If (($numberOfParameters_i>=1) && (Value type($first_v)=Is pointer))
		$table_ptr:=$first_v
	Else 
		$table_ptr:=Current form table
	End if 
	
	$recordNumberGiven_b:=($numberOfParameters_i>=2)
	$recordNumber_i:=$inRecordNumber_i
	$showLockedGiven_b:=($numberOfParameters_i>=3)
	$showLocked_b:=$inShowlockedmessage_b
End if 

If (Not(Is nil pointer($table_ptr)))  // DB040330
	If (Not($recordNumberGiven_b))
		$recordNumber_i:=Record number($table_ptr->)
		UNLOAD RECORD($table_ptr->)
	End if 
	
	If ($showLockedGiven_b)  // [1]
		Fnd.IO.ShowLockedMessage_b:=$showLocked_b  // [1]
	End if   // [1]
	
	// Checked here, before any new process, so a missing form costs nothing.
	FORM GET NAMES($table_ptr->; $formNames_at; Fnd.IO.InputFormName_t; *)
	
	If (Size of array($formNames_at)=0)
		Fnd_Gen_BugAlert("Fnd_IO_DisplayRecord"; "Table ["+Table name($table_ptr)+"] has no form named \""+Fnd.IO.InputFormName_t+"\".")
		
	Else 
		If ((Fnd.IO.MultiWindow_b) | (Fnd_Gen_CurrentFormType#Fnd_Gen_OutputForm))
			// DB051229 - Restructured everything in this If statement.
			If ($recordNumber_i=New record)  // DB050301
				$processName_t:="Fnd_IO "+Table name($table_ptr)+" New Record "+String(Tickcount)
			Else 
				$processName_t:="Fnd_IO "+Table name($table_ptr)+" Record "+String($recordNumber_i)
			End if 
			
			$processNumber_i:=Process number($processName_t)  // See if the process already exists. We'll use this in a moment.
			
			If ($processNumber_i=0)
				// We're going to create a named selection to pass off to the new process.
				//    We'll try to use a semaphore to protect it, but we'll still launch the new
				//   process even if we have problems with the semaphore. That's why the
				//   semaphore call isn't in an If statement.
				// DB050227 - Removed the If test here.
				Use (Storage.Fnd.IO)
					Storage.Fnd.IO.passSelectionReceived:=False
				End use 
				
				// A record opened from the Fnd_Out list tells that list's window about each save with CALL FORM
				//   (Fnd_IO_NotifyList); any other caller keeps the outside call (Fnd_IO_RecordEdited).
				//   A list window the caller supplied wins over the one detected here.
				If ($listWindow_i=0)
					If ((Fnd_Out_Active) && (Form#Null) && (Form.listData#Null))
						$listWindow_i:=Current form window
					End if 
				End if 
				
				$ignore_b:=Semaphore("$Fnd_IO_PassSelectionSemaphore"; 300)
				COPY NAMED SELECTION($table_ptr->; "<>Fnd_IO_PassSelection")
				$processNumber_i:=New process("Fnd_IO_DisplayRecord2"; Fnd_Gen_DefaultStackSize; $processName_t; New object("tableNumber"; Table($table_ptr); "recordNumber"; $recordNumber_i; "callingProcess"; Current process; "showLockedMessage"; Bool(Fnd.IO.ShowLockedMessage_b); "listWindow"; $listWindow_i; "addMultiple"; Bool(Fnd.IO.AddMultipleRecords_b)); *)
				// Now wait to make sure the new process has the selection, and then
				//   clean up our named selection and semaphore.
				// DB050227 - Removed the If test here.
				$timeout_i:=Tickcount+(60*10)  // Timeout after 10 seconds.
				While ((Not(Storage.Fnd.IO.passSelectionReceived)) & (Tickcount<=$timeout_i))
					DELAY PROCESS(Current process; 5)
				End while 
				CLEAR NAMED SELECTION("<>Fnd_IO_PassSelection")
				CLEAR SEMAPHORE("$Fnd_IO_PassSelectionSemaphore")
				
			Else 
				BRING TO FRONT($processNumber_i)
			End if 
			
			
		Else 
			Fnd_IO_DisplayRecord3($recordNumber_i)  // We're staying in this process.
		End if 
	End if 
	
	Fnd.IO.ShowLockedMessage_b:=True  // [1]
	
End if 
$displayResult_i:=$processNumber_i  // JDH 20230207