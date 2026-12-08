//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_GetProcessWindowRef (process number) --> Number

// Returns the window ref for the frontmost window of the specified process.
// There's also a Fnd_Wnd_GetProcessWindowRef method, but it may not be installed.

// Access: Private

// Parameters: 
//   $processNumber_i : Longint : A process number

// Returns: 
//   $foundRef_i : Longint : A window reference or 0

// Created by Dave Batton on Jul 3, 2003
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($processNumber_i : Integer)->$foundRef_i : Integer

var $windowRef : Integer


If (Fnd_Shell_IsPreemptive)
	$foundRef_i:=Fnd_Gen_AskCooperative(Current method name; New collection($processNumber_i))
	
Else 
	//%T-
	$foundRef_i:=0

	$windowRef:=Frontmost window

	Repeat 
		If (Window process($windowRef)=$processNumber_i)
			$foundRef_i:=$windowRef
		End if 
		$windowRef:=Next window($windowRef)
	Until (($windowRef=0) | ($foundRef_i#0))
	//%T+
End if 
