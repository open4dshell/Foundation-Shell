//%attributes = {"invisible":true,"folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_Init

// Initializes both the process and interprocess variables used by the Virtual Structure routines.
// Designed to be called at the beginning of any Protected routines to make sure
//   the necessary variables are initialized.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Updated to version 4.0.2 (skipped 4.0.1).
//   Initializes the new table and field arrays.
// Modified by Dave Batton on Sep 16, 2004
//   Updated the version number to 4.0.4.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_VS_Info method.
// Modified by Dave Batton on Feb 13, 2005
//   Added error handling to present a better error message for 4D 2004's strict naming rules.
// Modified by: Walt Nelson (2/11/10) - added * to SET TABLE TITLES & SET FIELD TITLES
// Modification : Vincent TOURNIER(12/9/11) to check for valid last field number
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $tableNumber_i; $lastTableNumber_i; $giveUpTime_i : Integer
var $firstTime_b : Boolean

Fnd_Init  // All Init methods must call this method

If (Fnd.VS=Null)  // So we only do this once per process. Built first: the session setup below uses it.
	Fnd.VS:=New object("OldErrorHandler_t"; ""; "CurrentTable_t"; "")  // Used by Fnd_VS_HandleError
End if 

If ((Storage.Fnd.VS=Null) || (Not(Bool(Storage.Fnd.VS.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.VS=Null)
			Storage.Fnd.VS:=New shared object("Initialized"; False; "initializing"; False)
		End if 
		Use (Storage.Fnd.VS)
			If (Storage.Fnd.VS.tables=Null)
				Storage.Fnd.VS.tables:=New shared collection  // One {number; name; fields} per table; see Fnd_VS_TableEntry.
			End if 
			$firstTime_b:=Not(Bool(Storage.Fnd.VS.initializing))  // The first process to arrive does the work; the others wait below.
			Storage.Fnd.VS.initializing:=True
		End use 
	End use 
	
	If (Not($firstTime_b))
		$giveUpTime_i:=Tickcount+(30*60)  // 30 seconds.
		While ((Not(Bool(Storage.Fnd.VS.Initialized))) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 5)
		End while 
		If (Not(Bool(Storage.Fnd.VS.Initialized)))  // It never finished (it may have aborted): do the setup here.
			Fnd_Gen_BugAlert(Current method name; "Another process did not finish initialising Fnd_VS within 30 seconds; this one is doing it.")
			$firstTime_b:=True
		End if 
	End if 
	
	If ($firstTime_b)
		Fnd.VS.OldErrorHandler_t:=Method called on error  // DB050213
		ON ERR CALL("Fnd_VS_HandleError")  // DB050213
		
		$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")
		For ($tableNumber_i; 1; $lastTableNumber_i)
			If (Is table number valid($tableNumber_i))
				If (Fnd_VS_NbrValidFields($tableNumber_i)>0)  // Modification : Vincent TOURNIER(9/12/11)
					Fnd_VS_AddTable(Table($tableNumber_i))
					Fnd.VS.CurrentTable_t:=Table name($tableNumber_i)  // Used by the error handler.
					Fnd_VS_ApplyFieldTitles($tableNumber_i)
				End if 
			End if 
		End for 
		
		Fnd.VS.CurrentTable_t:=""
		Fnd_VS_ApplyTableTitles
		ON ERR CALL(Fnd.VS.OldErrorHandler_t)  // DB050213
		
		Use (Storage.Fnd.VS)
			Storage.Fnd.VS.Initialized:=True  // Last, so a waiting process sees a finished structure.
		End use 
	End if 
End if 

