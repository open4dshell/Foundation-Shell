//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_ComponentInfo (component name; info requested) --> Text

// Pass this method a component name and name for the information
//   you want. If the component exists, Foundation will call its _Info routine,
//   pass it the info label, and return the result. This allows you to get
//   information from a component in a single call, rather than having to 
//   first test to see if the component is available.
// If the component isn't installed, "Component Not Available" will be returned.
// If the component doesn't have an _Info routine,
//   "Component Did Not Recognize Request" will be returned.
// We recommend that if a component doesn't recognize a request it should
//   return the text "Fnd_LabelNotRecognized".  This routine will return this
//   response as "Component Did Not Recognize Request".
// These values will not be localized so the calling method can test for them.
// "Foundation" is accepted as another name for "Fnd", Foundation as a whole:
//   see the Fnd_Info method.

// In a preemptive process, the component's _Info method must be thread-safe too, or
//   "Component Did Not Respond" will be returned.

// Access: Shared

// Parameters: 
//   $component_t : Text : The component name
//   $request_t : Text : Info desired

// Returns: 
//   $reply_t : Text : Response from component

// Created by Dave Batton on Feb 20, 2004
// Modified by Dave Batton on Jun 29, 2004
//   If "Fnd_Loc" and "language" are passed, this routine now returns
//   "EN" if the Localization component isn't installed.
// Modified by Dave Batton on Dec 12, 2004
//   Now returns Component Did Not Respond if the component doesn't have an _Info method.
// Modified by Dave Batton on Jan 30, 2005
//  This routine no longer changes the value of 4D's Error variable.
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-08 - Can be called from a preemptive process
// ----------------------------------------------------

#DECLARE($component_t : Text; $request_t : Text)->$reply_t : Text

var $errorMethod_t; $method_t; $result_t : Text
var $oldErrorValue_i : Integer

// We'll skip the Fnd_Gen_Init call, since Fnd_Gen_ComponentAvailable will do it anyway.

$reply_t:="Component Not Available"  // The default response.

If ($component_t="Foundation")  // The name a host developer sees; the method is Fnd_Info
	$component_t:="Fnd"
End if 

If (Fnd_Gen_ComponentAvailable($component_t))
	// Install error handling so we don't cause any errors.
	$oldErrorValue_i:=Error  // DB050130
	$errorMethod_t:=Method called on error
	ON ERR CALL("Fnd_Gen_SilentError")
	Error:=0
	
	$method_t:=$component_t+"_Info"
	EXECUTE METHOD($method_t; $result_t; $request_t)
	Case of 
		: ($result_t=$request_t)  // DB041212 - This happens if the component doesn't have an _Info method.
			$reply_t:="Component Did Not Respond"
			
			Case of 
				: ($component_t="Fnd_Loc") & ($request_t="language")
					$reply_t:="EN"
			End case 
			
		: (Error=0)
			$reply_t:=$result_t
			
		Else 
			$reply_t:="Component Did Not Respond"
			
			// Do some special handling.
			Case of 
				: ($component_t="Fnd_Loc") & ($request_t="language")
					$reply_t:="EN"
			End case 
	End case 
	
	// Restore the previous error value and error handler.
	ON ERR CALL($errorMethod_t)
	Error:=$oldErrorValue_i  // DB050130
End if 

$reply_t:=$reply_t