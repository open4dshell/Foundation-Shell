//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_WriteComments {(Method Name; Do not use)}

// This method will create documentation comments
//   it is based on the assumption that you format your
//    method header comments in the same manner as Foundation
//  The second paramater is just used to trigger the method
//   starting in a new process, you should not pass anything in this parameter

// Access: Shared

// Parameters:
//   $inMethodName_t : Text : Either pass 
//       (a) "" - All methods (or don't pass any parameters)
//       (b) "Prefix" - Only methods which match a prefix (Eg. Fnd_Art)
//       (c) "Specific method name" - write comments for that method
//   $inDoNotUse_i : Longint : Do not use this

// Created by Wayne Stewart
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inMethodName_t : Text; $inDoNotUse_i : Integer)

var $CurrentMethod_i; $NumberOfMethods_i; $Position_i; $ProcessID_i; $StackSize_i : Integer
var $FirstChars_t; $MethodCode_t; $MethodName_t; $ThreadSafe_t; $ThreadSafeSection_t : Text
var $Attributes_o : Object

ARRAY TEXT($MethodCode_at; 0)
ARRAY TEXT($MethodNames_at; 0)

$StackSize_i:=Fnd_Gen_DefaultStackSize

If (Count parameters=2)
	
	METHOD GET PATHS(Path project method; $MethodNames_at)
	
	$MethodName_t:=$inMethodName_t
	
	If (Length($MethodName_t)>0)  //  A method name or prefix has been specified
		
		$NumberOfMethods_i:=Count in array($MethodNames_at; $MethodName_t)
		
		If ($NumberOfMethods_i=1)  // exactly one match (use this specific method)
			APPEND TO ARRAY($MethodNames_at; $MethodName_t)
		Else 
			
			$NumberOfMethods_i:=Size of array($MethodNames_at)
			For ($CurrentMethod_i; $NumberOfMethods_i; 1; -1)  // Go Backwards
				If ($MethodNames_at{$CurrentMethod_i}=($MethodName_t+"@"))
				Else 
					DELETE FROM ARRAY($MethodNames_at; $CurrentMethod_i)
				End if 
				
			End for 
			
		End if 
		
	End if 
	
	$NumberOfMethods_i:=Size of array($MethodNames_at)
	
	METHOD GET CODE($MethodNames_at; $MethodCode_at)
	
	ARRAY TEXT($MethodComments_at; $NumberOfMethods_i)
	
	For ($CurrentMethod_i; 1; $NumberOfMethods_i)
		$MethodCode_t:=$MethodCode_at{$CurrentMethod_i}
		
		$Position_i:=Position("comment added and reserved by 4D.\r"; $MethodCode_t)
		
		$MethodCode_t:=Substring($MethodCode_t; $Position_i+Length("comment added and reserved by 4D.\r"))
		
		//  Threadsafe?
		METHOD GET ATTRIBUTES($MethodNames_at{$CurrentMethod_i}; $Attributes_o)
		$ThreadSafe_t:=OB Get($Attributes_o; "preemptive")
		
		Case of 
			: ($ThreadSafe_t="capable")
				$ThreadSafeSection_t:="\rPreemptive\r"
				
			: ($ThreadSafe_t="incapable")
				$ThreadSafeSection_t:="\rCooperative\r"
				
			: ($ThreadSafe_t="indifferent")
				$ThreadSafeSection_t:="\rPreemptive capable\r"
				
		End case 
		
		$MethodCode_t:=Replace string($MethodCode_t; "\r  // Access: Shared\r"; "\r  // Access: Shared\r"+$ThreadSafeSection_t)
		$MethodCode_t:=Replace string($MethodCode_t; "\r  // Access: Private\r"; "\r  // Access: Shared\r"+$ThreadSafeSection_t)
		
		//  End Threadsafe section
		
		$MethodCode_t:=Replace string($MethodCode_t; "  // ----------------------------------------------------\r"; "")
		$MethodCode_t:=Replace string($MethodCode_t; "// ----------------------------------------------------\r"; "")
		
		$MethodCode_t:=Replace string($MethodCode_t; "  // Project Method: "; "")
		$MethodCode_t:=Replace string($MethodCode_t; "// Project Method: "; "")
		
		$MethodCode_t:=Replace string($MethodCode_t; "  // "; "")
		$MethodCode_t:=Replace string($MethodCode_t; "// "; "")
		
		$Position_i:=Position("Created by"; $MethodCode_t)
		
		$MethodCode_t:=Substring($MethodCode_t; 1; ($Position_i-3))
		
		$FirstChars_t:=Substring($MethodCode_t; 1; 2)
		While ($FirstChars_t="\r\r")
			$MethodCode_t:=Substring($MethodCode_t; 2)
			$FirstChars_t:=Substring($MethodCode_t; 1; 2)
		End while 
		
		$MethodComments_at{$CurrentMethod_i}:="Fnd-6 method"+Char(13)+Char(13)+$MethodCode_t
		
	End for 
	
	METHOD SET COMMENTS($MethodNames_at; $MethodComments_at)
	
Else 
	
	If (Count parameters=1)
		$MethodName_t:=$inMethodName_t
	Else 
		$MethodName_t:=""
	End if 
	
	// This version allows for any number of processes
	// $ProcessID_i:=New Process(Current method name;$StackSize_i;Current method name;0)
	
	// On the other hand, this version allows for one unique process
	$ProcessID_i:=New process(Current method name; $StackSize_i; Current method name; $MethodName_t; 0; *)
	
	RESUME PROCESS($ProcessID_i)
	SHOW PROCESS($ProcessID_i)
	BRING TO FRONT($ProcessID_i)
End if 