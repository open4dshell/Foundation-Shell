//%attributes = {"shared":true,"preemptive":"capable","invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Assert ($condition_b : Boolean; $message_t : Text) --> $holds_b : Boolean

// Checks an assumption and returns it unchanged, so one call both checks it and
//   guards the code that depends on it. A true condition does nothing else.

// A false condition is reported, never raised:
//   - during a test run, it is recorded as a failure through Fnd_Test_Assert;
//   - when Foundation runs interpreted, it opens the debugger;
//   - otherwise it goes to Fnd_Gen_BugAlert, which logs it and shows a
//     notification for ten seconds, so the process carries on.

// ```
//   If (Fnd_Gen_Assert($customer_e#Null; "No customer for order "+String($order_e.ID)))
//   	$name_t:=$customer_e.name
//   End if
// ```

// Access: Shared

// Parameters:
//   $condition_b : Boolean : The assumption
//   $message_t : Text : What was expected, and what was found

// Returns:
//   $holds_b : Boolean : The condition, unchanged

// Created by Wayne Stewart (Claude) on 2026-11-25, after Dani Beaubien's DEV_ASSERT (CodeAnalysis)
// ----------------------------------------------------

#DECLARE($condition_b : Boolean; $message_t : Text)->$holds_b : Boolean

var $callChain_c; $callers_c : Collection
var $caller_t : Text

$holds_b:=$condition_b

If (Not($holds_b))
	
	// The caller is the first frame that is neither the wrapper nor this method.
	$callChain_c:=Fnd_Shell_CommandWrapper("Get call chain")
	$callers_c:=$callChain_c.query("name # :1 AND name # :2 AND type # :3"; "Fnd_Shell_CommandWrapper"; "Fnd_Gen_Assert"; "formula")
	$caller_t:=($callers_c.length>0) ? $callers_c[0].name : ""
	
	Case of 
		: (Fnd_Test_IsRunning)
			Fnd_Test_Assert(False; $caller_t+": "+$message_t)
			
		: (Not(Is compiled mode))
			TRACE  // The caller is one frame up; $message_t says what failed.
			
		Else 
			Fnd_Gen_BugAlert($caller_t; $message_t; New object("seconds"; 10))
			
	End case 
	
End if 
