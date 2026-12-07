//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_Trace

// Call anywhere a developer-triggered breakpoint is wanted. Opens the
// debugger while Caps Lock is down, and does nothing once compiled.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (2022-04-21)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


If (Is compiled mode)  // Don't contine if Foundation is compiled
Else 
	//var $startTrace_b : Boolean
	//$startTrace_b:=false
	
	If (Caps lock down)
		TRACE
	End if 
	
End if 
