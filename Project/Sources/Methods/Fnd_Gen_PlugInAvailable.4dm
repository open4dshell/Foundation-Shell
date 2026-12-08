//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_PlugInAvailable (plug-in name) --> Boolean

// Returns true if the plug-in is installed. This is done by executing a valid
//   call to the plug-in, then checking to see if 4D set the Error variable to
//   something other than zero.

// Access: Shared

// Parameters: 
//   $plugIn_t : Text : The name of the plug-in

// Returns: 
//   $available_b : Boolean : True if the plug-in is available

// Created by Dave Batton on Jul 27, 2003
// Modified by Dave Batton on Jan 30, 2005
//  This routine no longer changes the value of 4D's Error variable.
// Modified by Dave Batton on Feb 7, 2006
//   Now checks specifically for version 4.2 of the Foundation Extras component.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

// ### - This routine still needs support for non-English versions of the plug-ins.

#DECLARE($plugIn_t : Text)->$available_b : Boolean

var $errorMethod_t; $code_t : Text
C_LONGINT(Error; $oldErrorValue_i)


If (Fnd_Shell_IsPreemptive)
	$available_b:=Fnd_Gen_AskCooperative(Current method name; New collection($plugIn_t))  // Calling a plug-in is not thread-safe
	
Else 
	Fnd_Gen_Init

	$available_b:=False

	$oldErrorValue_i:=Error  // DB050130
	$errorMethod_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	Error:=0

	Case of 
			// Modified by: Walt Nelson (11/8/10) Extras has been replaced with 4D code
			//: ($plugIn_t="Foundation Extras")
			//  `$code_t:="Fnd_Gen_Result_i:=Get String Width (\"Test\";\"Helvetica\";12;0)"
			//$code_t:="Fnd_Gen_Result_i:=Fnd_Gen_ExtrasVersion "  ` Just get the value of a constant in the plug-in. DB060207: Updated to look at a new constant.
			//EXECUTE FORMULA($code_t)  ` If the plug-in isn't there, 4D will set the Error variable.
			//If (Fnd_Gen_Result_i<Num(Fnd_Gen_Info ("minimum_extras_version")))
			//Error:=1  ` An older version is installed.
			//End if 
		
		: ($plugIn_t="TextProperties")  // Not currently documented, but it works.
			$code_t:="Fnd.Gen.Result_i:=TP_TextProperties (\"Test\";Fnd.Gen.Result_i;Fnd.Gen.Result_i;\""+"Helvetica\";12;0)"
			EXECUTE FORMULA($code_t)  // If the plug-in isn't there, 4D will set the Error variable.
		
		: ($plugIn_t="ToolBoxPack")
			$code_t:="Fnd.Gen.Result_i:=tp_EqualString (\"a\";\"b\";1;1)"
			EXECUTE FORMULA($code_t)  // If the plug-in isn't there, 4D will set the Error variable.
		
		: ($plugIn_t="4D View")
			$code_t:="Fnd.Gen.Result_i:=PV Index to color (10)"
			EXECUTE FORMULA($code_t)  // If the plug-in isn't there, 4D will set the Error variable.
		
		: ($plugIn_t="4D Write")
			$code_t:="Fnd.Gen.Result_t:=WR Error text (-43)"
			EXECUTE FORMULA($code_t)  // If the plug-in isn't there, 4D will set the Error variable.
		
		: ($plugIn_t="4D Draw")
			$code_t:="Fnd.Gen.Result_i:=DR Index to color (10)"
			EXECUTE FORMULA($code_t)  // If the plug-in isn't there, 4D will set the Error variable.
	End case 

	$available_b:=(Error=0)

	// Restore the previous error value and error handler.
	ON ERR CALL($errorMethod_t)
	Error:=$oldErrorValue_i  // DB050130
End if 
