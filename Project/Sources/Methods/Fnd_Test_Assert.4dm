//%attributes = {"shared":true,"preemptive":"capable","invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Test_Assert ($ok_b : Boolean; $message_t : Text)

// Records one assertion and writes it to the Fnd_Test log. Use in test methods,
// Foundation's or a host's, in place of ASSERT. A failure is counted, not raised.

// Nothing interactive happens, so a test behaves the same run from the IDE or
// headlessly under Fnd_FCS_TestRunner. Results are read from the log, or from
// testResults.json when the runner wrote them.

// Access: Shared

// Parameters:
//   $ok_b      : Boolean : The condition being asserted
//   $message_t : Text : What was expected, and what was found

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-10
// ----------------------------------------------------

#DECLARE($ok_b : Boolean; $message_t : Text)

var $callChain_c; $callers_c : Collection
var $caller_t : Text

// The caller is the first frame that is neither the wrapper nor this method.

$callChain_c:=Fnd_Shell_CommandWrapper("Get call chain")
$callers_c:=$callChain_c.query("name # :1 AND name # :2 AND type # :3"; "Fnd_Shell_CommandWrapper"; "Fnd_Test_Assert"; "formula")
$caller_t:=($callers_c.length>0) ? $callers_c[0].name : ""

If ((Storage.test=Null) || (Storage.test.closed))
	
	Use (Storage)
		Storage.test:=New shared object("passed"; 0; "failed"; 0; "closed"; False; "assertions"; New shared collection)
	End use 
	
	// Logging is per process, so arm it wherever the test is running.
	//   Fnd_Log_UseLog declares the log if it does not exist yet.
	Fnd_Log_UseLog("Fnd_Test")
	Fnd_Log_Enable(True)
	
End if 

Use (Storage.test)
	
	If ($ok_b)
		Storage.test.passed:=Storage.test.passed+1
		
	Else 
		Storage.test.failed:=Storage.test.failed+1
		Storage.test.assertions.push(New shared object("ok"; False; "message"; $message_t))
		
	End if 
	
End use 

Fnd_Log_AddEntry(($ok_b ? "pass" : "FAIL"); $caller_t; $message_t)
