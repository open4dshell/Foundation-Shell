//%attributes = {"invisible":true,"preemptive":"capable"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_AskCooperative (method {; parameters}) --> Variant

// Runs one of Foundation's methods in a cooperative process, waits for it to finish, however
//   long that takes, and returns its answer. A cooperative caller runs it in its own process.

// A method can use this on itself, so that a command that is not thread-safe needs no method
//   of its own:

// ```
//   If (Fnd_Shell_IsPreemptive)
//       $inGroup_b:=Fnd_Gen_AskCooperative(Current method name; New collection($user_t))
//   Else 
//       //%T-
//       $inGroup_b:=User in group($user_t; "Design")
//       //%T+
//   End if
// ```

// The parameters and the answer pass through Storage, so they cannot be pointers. The method
//   runs with its own selections, current form and process variables. Never call this inside
//   a Use block or while holding a semaphore that the method needs.

// Access: Private

// Parameters:
//   $method_t : Text : The method to run
//   $parameters_c : Collection : Its parameters (optional)

// Returns:
//   $answer_v : Variant : What the method returned, if anything

// Created by Wayne Stewart (Claude) on 2026-12-08
// ----------------------------------------------------

#DECLARE($method_t : Text; $parameters_c : Collection)->$answer_v : Variant

var $key_t; $processName_t : Text
var $processNumber_i : Integer
var $request_o : Object

If (Count parameters<2)
	$parameters_c:=New collection
End if 

If (Fnd_Shell_IsPreemptive)
	// A process waits for its answer, so it has one request at a time and its number is key enough.
	$key_t:=String(Current process)
	$processName_t:="$Fnd_Gen_AnswerCooperative"+$key_t
	Fnd_Shell_ExcludeFromQuit($processName_t)  // Calls Fnd_Init
	
	Use (Storage.Fnd)
		If (Storage.Fnd.cooperative=Null)
			Storage.Fnd.cooperative:=New shared object
		End if 
		
		Use (Storage.Fnd.cooperative)
			$request_o:=New shared object("method"; $method_t; "done"; False)
			Storage.Fnd.cooperative[$key_t]:=$request_o
			$request_o.parameters:=$parameters_c.copy(ck shared; $request_o)
		End use 
	End use 
	
	$processNumber_i:=New process("Fnd_Gen_AnswerCooperative"; Fnd_Gen_DefaultStackSize; $processName_t; $key_t)
	
	// No time limit: the method may be waiting for the user. If it fails, its process ends.
	While ((Not($request_o.done)) & (Process number($processName_t)#0))
		DELAY PROCESS(Current process; 1)
	End while 
	
	If ($request_o.done)
		Case of 
			: (Value type($request_o.answer)=Is object)
				$answer_v:=OB Copy($request_o.answer)
			: (Value type($request_o.answer)=Is collection)
				$answer_v:=$request_o.answer.copy()
			Else 
				$answer_v:=$request_o.answer
		End case 
	Else 
		LOG EVENT(Into system standard outputs; $method_t+" did not finish in its cooperative process.")  // Not the log: it may be waiting for this
	End if 
	
	Use (Storage.Fnd.cooperative)
		OB REMOVE(Storage.Fnd.cooperative; $key_t)
	End use 
	
Else 
	$answer_v:=Formula from string($method_t).apply(Null; $parameters_c)  // By name, so the compiler does not follow the call.
End if 
