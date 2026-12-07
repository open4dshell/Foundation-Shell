//%attributes = {"invisible":true,"shared":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_DoesMethodExist ($methodName_t) --> Longint

// Replaces call to the old plugin which was deprecated in V14

// Access: Shared

// Parameters:
//   $methodName_t : Text : $methodName_t

// Returns:
//   $methodExists_i : Longint : -> 1 if method exists

// Created by Walt Nelson on July 17, 2014:
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------


#DECLARE($methodName_t : Text)->$methodExists_i : Integer

var $key_t : Text

ARRAY TEXT($names_at; 0)

If (Fnd_Shell_IsPreemptive)
	
	// Looked up once per name, in a cooperative process. A preemptive process means a
	//   compiled host, and that cannot gain methods.
	$key_t:=Lowercase($methodName_t)
	Fnd_Shell_InitStorage
	
	If (Storage.Fnd.Shell.hostMethods[$key_t]=Null)
		Fnd_Gen_RunCooperative("Fnd_Shell_FindMethod"; $methodName_t)
	End if 
	
	$methodExists_i:=Num(Storage.Fnd.Shell.hostMethods[$key_t])
	
Else 
	//%T-
	METHOD GET NAMES($names_at; $methodName_t; *)  // * means get the host methods
	//%T+
	$methodExists_i:=Num(Size of array($names_at)>0)
	
End if 
