//%attributes = {"invisible":true}
// ----------------------------------------------------
// Project Method: Fnd_VS_Load

// Makes Storage.Fnd.VS, with the table and field titles, and gives the titles to 4D for
//   the whole session. SET TABLE TITLES is not thread-safe, so this runs through
//   Fnd_Gen_RunLoader, once per session.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

var $tableNumber_i; $lastTableNumber_i; $giveUpTime_i : Integer
var $firstTime_b : Boolean

Fnd_Init  // May be running in its own process

If (Fnd.VS=Null)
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
