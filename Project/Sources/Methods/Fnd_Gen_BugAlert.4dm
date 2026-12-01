//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_BugAlert (method{; details{; options}})

// Reports a code bug without blocking the caller: a Foundation log entry, a
//   line in the system standard output, and an alert shown by another process
//   so this one carries on.

// The alert shows the method and the description only. Diagnostic detail
//   belongs in options.columns, which is logged but not shown.

// options.seconds turns the alert into a self-dismissing notification of that
//   many seconds instead of a modal dialog. Pass it from any call site that
//   knows nobody is watching: a modal in an unattended process waits forever,
//   and the compile-check scheduler stops answering behind one. A notification
//   is not guaranteed to be seen - the OS may suppress or silence it - so it
//   buys "will not block", not "will be read".

// ```
//   Fnd_Gen_BugAlert(Current method name; "No number known for \""+$name_t+"\".")
//   Fnd_Gen_BugAlert(Current method name; "Lookup failed."; {columns: [$module_t; $code_t]})
// ```

// Access: Shared

// Parameters:
//   $methodName_t : Text : Method name (4D's 'Current method name' function doesn't work in components)
//   $description_t : Text : Details about the problem (optional)
//   $options_o : Object : { columns : Collection ; seconds : Integer } extra detail, logged only, and
//       the self-dismiss time in seconds; 0 or absent means a sticky dialog (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 15, 2003
// Modified by Dave Batton on Feb 16, 2004
//   Took out an unused Else statement on line 27.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

// ### - Add localization support?

#DECLARE($methodName_t : Text; $description_t : Text; $options_o : Object)

var $extras_t; $PID_t; $message_t : Text
var $column_v : Variant
var $extras_c : Collection
var $numberOfParameters_i : Integer
var $seconds_i : Integer

$numberOfParameters_i:=Count parameters

If (($numberOfParameters_i>=3) && ($options_o#Null) && (Bool($options_o.dialogOnly)))
	
	// Reached on the UI worker, not on the caller's process. Excluded from the
	//   quit sweep so the process cannot be closed out from under its own dialog.
	If (Current process#1)
		Fnd_Shell_ExcludeFromQuit(Current process name)
	End if 
	
	$seconds_i:=Num($options_o.seconds)
	
	If ($seconds_i>0)
		
		// A notification rather than an alert, because nothing dismisses an
		//   ALERT except a person. See the header: this is the unattended case.
		DISPLAY NOTIFICATION($methodName_t; $description_t; $seconds_i)
		
	Else 
		ALERT("A problem has occurred in the "+$methodName_t+" method.\r\r"+$description_t+"\r\rPlease notify the database developer.")
		Fnd_Gen_Trace
		
	End if 
	
Else 
	
	$extras_c:=New collection
	
	If (($numberOfParameters_i>=3) && ($options_o#Null))
		
		If ($options_o.columns#Null)
			$extras_c:=$options_o.columns
		End if 
		
		// Absent reads as 0 through Num, which is the sticky dialog, so a
		//   caller that does not care passes nothing.
		$seconds_i:=Num($options_o.seconds)
		
	End if 
	
	For each ($column_v; $extras_c)
		$extras_t:=$extras_t+(($extras_t="") ? "" : " | ")+String($column_v)
	End for each 
	
	$PID_t:="PID: "+String(Current process)+" - "+Current process name
	
	If ($extras_t="")
		Fnd_Log_AddEntry($PID_t; $methodName_t; $description_t)
	Else 
		Fnd_Log_AddEntry($PID_t; $methodName_t; $description_t; $extras_t)
	End if 
	
	$message_t:=$PID_t+" | "+$methodName_t+" | "+$description_t
	
	If ($extras_t#"")
		$message_t:=$message_t+" | "+$extras_t
	End if 
	
	LOG EVENT(Into system standard outputs; $message_t)
	
	// Logged only while a test run is open: the suites exercise error paths
	//   on purpose, and each alert would otherwise reach the screen.
	If ((Application type#4D Server) && Not(Fnd_Test_IsRunning))
		
		CALL WORKER(Fnd_Gen_UIWorker; Current method name; $methodName_t; $description_t; New object("dialogOnly"; True; "seconds"; $seconds_i))
		
	End if 
	
End if 
