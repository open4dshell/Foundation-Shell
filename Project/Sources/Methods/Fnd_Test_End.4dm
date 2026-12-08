//%attributes = {"shared":true,"preemptive":"capable","invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Test_End

// Closes a test method and writes the tally to the Fnd_Test log. Call it as the
// last line of every test method, Foundation's or a host's.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-10
// ----------------------------------------------------

var $callChain_c; $callers_c : Collection
var $caller_t : Text

// The caller is the first frame that is neither the wrapper nor this method.
$callChain_c:=Fnd_Shell_CommandWrapper("Get call chain")
$callers_c:=$callChain_c.query("name # :1 AND name # :2 AND type # :3"; "Fnd_Shell_CommandWrapper"; "Fnd_Test_End"; "formula")
$caller_t:=($callers_c.length>0) ? $callers_c[0].name : ""

If (Storage.test=Null)
	Fnd_Log_UseLog("Fnd_Test")
	Fnd_Log_Enable(True)
	Fnd_Log_AddEntry("tally"; $caller_t; "no assertions were recorded")
	
Else 
	Fnd_Log_AddEntry("tally"; $caller_t; String(Storage.test.passed)+" passed, "+String(Storage.test.failed)+" failed")
	
	// Left in place for Fnd_FCS_TestRunner to collect. Marked closed so the
	//   next test method starts a fresh tally rather than adding to this one.
	Use (Storage.test)
		Storage.test.closed:=True
	End use 
	
End if 
