//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_ErrorHandler

// Installed as an error handler by our preferences loading routines. Usually
//   called because of an XML parsing error.  Displays an alert to the user.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Nov 20, 2003
// Modified by Dave Batton on May 30, 2004
//   replaced the Fnd_Loc_GetString call with a Fnd_Gen_GetString call.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

// Ahead of the Case of, so the 9925 the comment below calls routine stopped in
//   the debugger too. Every leaf element in the preferences file raises one, so
//   a headless run could not read a preferences file at all. Same treatment as
//   Fnd_Gen_BugAlert had on 2026-08-14.
//TRACE

var $errorMessage_t : Text
var $row_i; $column_i; $error_i : Integer

$error_i:=Error  // Displaying the error message may change the Error variable.

Case of 
	: ($error_i=9925)  // Null element error. We get these when we loop through the XML.  
		$error_i:=0  // This isn't a problem, so don't do anything.  But clear the Error variable.
		
	Else 
		If (Fnd.Pref.XMLElement_t#"")  // Without one, XML GET ERROR raises an error of its own, which would call this method again, for ever.
			XML GET ERROR(Fnd.Pref.XMLElement_t; $errorMessage_t; $row_i; $column_i)
		End if 
		If ($errorMessage_t#"")
			$errorMessage_t:=$errorMessage_t+". "  // 4D leaves the period off.
		End if 
		$errorMessage_t:=Fnd_Gen_GetString("Fnd_Pref"; "ErrorOpeningPrefsFile"; $errorMessage_t)
		$errorMessage_t:=$errorMessage_t+"  ["+String($error_i)+"]"
		
		If (Fnd_Shell_IsPreemptive)
			// Not an alert in another process: this one holds the preferences semaphore, and
			//   opening a window reads the preferences.
			Fnd_Gen_BugAlert("Fnd_Pref_ErrorHandler"; $errorMessage_t)
			
		Else 
			EXECUTE METHOD("Fnd_Pref_Alert"; *; $errorMessage_t)  // By name, so the compiler does not follow it
		End if 
		
End case 

Error:=$error_i
OK:=Num(Error=0)  // For our code that checks the OK variable.