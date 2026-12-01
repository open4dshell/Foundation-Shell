//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_CreateTable

// Global and IP variables accessed:

// Method Type:    Private

// Access: Shared

// Parameters:    None Used

// Returns:    Nothing

// Created by Wayne Stewart (Feb 27, 2009)
//  Wayne Stewart (Jun 18, 2009) Added code to delay until table is created
//   Moved table detection to same process, previously this created a new process every time
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release

// ----------------------------------------------------

var $Found_b : Boolean
var $CurrentTableNumber_i; $ProcessNumber_i; $lastTableNumber_i : Integer
var $SQLCommandText_t; $oldHandler_t : Text

$Found_b:=False
$lastTableNumber_i:=Fnd_Shell_CommandWrapper("Get last table number")
For ($CurrentTableNumber_i; 1; $lastTableNumber_i)
	If (Is table number valid($CurrentTableNumber_i))
		If (Table name($CurrentTableNumber_i)="Fnd_List")
			$Found_b:=True
			$CurrentTableNumber_i:=$lastTableNumber_i+1
		End if 
	End if 
End for 

// Only a host gets the table: Foundation running on its own (the tests, the build) must not alter its own structure.
If ((Not($Found_b)) & Fnd_Gen_RunningInHost)
	If (Current process=Process number("Application Process"))
		Fnd_Gen_WaitToContinue(True)
		$ProcessNumber_i:=New process(Current method name; Fnd_Gen_DefaultStackSize; "Create Lists Table")
		While (Fnd_Gen_WaitToContinue)
		End while 
	Else 
		$SQLCommandText_t:="CREATE TABLE Fnd_List (ID INT32 PRIMARY KEY, List_Name VARCHAR(80), List_Blob BLOB)"
		Begin SQL
			EXECUTE IMMEDIATE :$SQLCommandText_t;
		End SQL
		// SQL CREATE TABLE marks the table prevent_journaling; switch it back on. A failure leaves the table in place.
		$SQLCommandText_t:="ALTER TABLE Fnd_List ENABLE LOG"
		$oldHandler_t:=Method called on error
		ON ERR CALL("Fnd_Gen_SilentError")
		Begin SQL
			EXECUTE IMMEDIATE :$SQLCommandText_t;
		End SQL
		ON ERR CALL($oldHandler_t)
		DELAY PROCESS(Current process; 180)  // 4D needs a moment before the new table can be indexed.
		$SQLCommandText_t:="CREATE INDEX Fnd_List_Name_BTree ON Fnd_List (List_Name)"
		Begin SQL
			EXECUTE IMMEDIATE :$SQLCommandText_t;
		End SQL
		// ORDA sees the new table after a restart; Fnd_List_Init tells the developer so.
		Fnd_Gen_WaitToContinue(False)
	End if 
End if 
