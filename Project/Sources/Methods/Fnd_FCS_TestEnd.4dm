//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_TestEnd

// Closes the run opened by Fnd_FCS_TestAssert and writes the tally to the
// "Fnd_FCS_Test" log through Fnd_Log where the project has Fnd_Log.

// The portable half of the harness. Fnd_Test_End is Foundation's own and stays
// in Fnd_Test; see Fnd_FCS_TestAssert for why both exist.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-23
// ----------------------------------------------------

var $callChain_c; $callers_c : Collection
var $caller_t : Text
var $tally_t : Text

$callChain_c:=Fnd_Shell_CommandWrapper("Get call chain")
$callers_c:=$callChain_c.query("name # :1 AND name # :2 AND type # :3"; "Fnd_Shell_CommandWrapper"; "Fnd_FCS_TestEnd"; "formula")
$caller_t:=($callers_c.length>0) ? $callers_c[0].name : ""

If (Storage.test=Null)
	$tally_t:="no assertions were recorded"

Else 
	$tally_t:=String(Storage.test.passed)+" passed, "+String(Storage.test.failed)+" failed"

	Use (Storage.test)
		Storage.test.closed:=True
	End use 

End if 

// Reached by name, as in Fnd_FCS_TestAssert, so the folder compiles without Fnd_Log.
If (UTIL_CodeAvailable("Fnd_Log_AddEntry"))

	// Repeated rather than assumed: End can be reached without Assert having
	//   opened the run. Fnd_Log_UseLog declares the log if it is not there yet.
	EXECUTE METHOD("Fnd_Log_UseLog"; *; "Fnd_FCS_Test")
	EXECUTE METHOD("Fnd_Log_Enable"; *; True)
	EXECUTE METHOD("Fnd_Log_AddEntry"; *; New object("logLevel"; 1); "tally"; $caller_t; $tally_t)

End if
