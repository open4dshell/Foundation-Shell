//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_TestAssert ($ok_b : Boolean; $message_t : Text)

// Records one assertion against the same Storage.test contract
// Fnd_FCS_TestRunner reads, and writes it to the "Fnd_FCS_Test" log through
// Fnd_Log where the project has Fnd_Log.

// The portable half of the harness. Fnd_Test_Assert is Foundation's own and
// stays in Fnd_Test; it does the same bookkeeping and then writes the
// "Fnd_Test" log. This copy writes its own "Fnd_FCS_Test" log, so the Fnd_FCS
// folder can travel as a complete unit: devSync pairs folders by name, and a
// folder whose harness lives in another folder is not one.

// The tally and the failure messages are also in Storage.test, which is what
// Fnd_FCS_TestRunner reports in schedulerResult.json.

// Access: Private

// Parameters:
//   $ok_b      : Boolean : The condition being asserted
//   $message_t : Text : What was expected, and what was found

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-23
// ----------------------------------------------------

#DECLARE($ok_b : Boolean; $message_t : Text)

var $callChain_c; $callers_c : Collection
var $caller_t : Text
var $level_i : Integer

// The caller is the first frame that is neither the wrapper nor this method. Through
//   the wrapper because 4D renamed command 1662: it is Get call chain to 20 LTS
//   and Call chain from 20 R10. This is the only call a host has to adapt, and
//   the hub already calls Call chain directly.
$callChain_c:=Fnd_Shell_CommandWrapper("Get call chain")
$callers_c:=$callChain_c.query("name # :1 AND name # :2 AND type # :3"; "Fnd_Shell_CommandWrapper"; "Fnd_FCS_TestAssert"; "formula")
$caller_t:=($callers_c.length>0) ? $callers_c[0].name : ""

If ((Storage.test=Null) || (Storage.test.closed))

	Use (Storage)
		Storage.test:=New shared object("passed"; 0; "failed"; 0; "closed"; False; "assertions"; New shared collection)
	End use 


End if 

Use (Storage.test)

	If ($ok_b)
		Storage.test.passed:=Storage.test.passed+1

	Else 
		Storage.test.failed:=Storage.test.failed+1
		Storage.test.assertions.push(New shared object("ok"; False; "message"; $message_t))

	End if 

End use 

// Reached by name, so the Fnd_FCS folder still compiles in a project without
//   Fnd_Log; there the entry is skipped and Storage.test is the only record.
If (UTIL_CodeAvailable("Fnd_Log_AddEntry"))

	// Fnd_Log_UseLog declares the log if it does not exist yet; selection is per
	//   process, so it is repeated here rather than assumed from an earlier call.
	EXECUTE METHOD("Fnd_Log_UseLog"; *; "Fnd_FCS_Test")
	EXECUTE METHOD("Fnd_Log_Enable"; *; True)

	// Level 1 is info and 4 is error: the numbers Fnd_Log_Entry accepts.
	$level_i:=($ok_b) ? 1 : 4

	EXECUTE METHOD("Fnd_Log_AddEntry"; *; New object("logLevel"; $level_i); ($ok_b ? "pass" : "FAIL"); $caller_t; $message_t)

End if
