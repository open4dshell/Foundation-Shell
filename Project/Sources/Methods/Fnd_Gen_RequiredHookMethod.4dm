//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_RequiredHookMethod (method name)

// Creates the specified method in the host database if it doesn't already exist, but only
//   with the developer's agreement, asked once per session.
// If it does already exist and the host is interpreted, its declared parameters
//   and return type are compared with those Foundation now uses. A mismatch is
//   recorded for Fnd_Gen_GeneratedReport. A hook holds the host developer's own code,
//   so it is never rewritten. A hook that declares nothing cannot be
//   compared, as its parameters may be typed in a Compiler_ method; where
//   Foundation passes it parameters or expects a result, it is recorded as
//   left unchanged for the developer to check.
// In a host new to Foundation (no Fnd_ method when the session began), Fnd_Hook_Shell_Startup
//   is created with a line that opens every input form with DIALOG (see Fnd_IO_UseDialog).

// Access: Shared

// Parameters:
//   $methodName_t : Text : The name of the method to create

// Returns: Nothing

// Created by Walt Nelson on Apr 25, 2009 based on Fnd_Gen_RequiredHostMethod
// Called from: Fnd_Gen_Init
// be sure to update Fnd_Gen_Init when you add a new item here
// Added by: Walt Nelson (2/18/10) - Fnd_Hook_Shell_QueryEditor
// Modified by: Walt Nelson (6/24/10) now there are 7 properties, docs are wrong...
// Modified by: Walt W Nelson (7/17/14) fixed AP Does method for v14
// Modified by Wayne Stewart, (2018-05-17) - Fnd_Menu_EnableDisableItems to fix greyed out menus
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-24 - a new host's startup hook turns DIALOG on
// ----------------------------------------------------

#DECLARE($methodName_t : Text)

var $code_t; $cr_t; $line_t; $existingCode_t; $hostSignature_t; $templateSignature_t; $description_t : Text
var $missing_b : Boolean

$missing_b:=(Fnd_Shell_DoesMethodExist($methodName_t)=0)

// An existing hook is only inspected in an interpreted host; it is never written.
If ($missing_b || Not(Is compiled mode(*)))
	If (Fnd_Gen_RunningInHost)  // Prevents the method from accidentally getting added to a Foundation component.
		$code_t:=Fnd_Gen_HookTemplate($methodName_t)
		
		If (Length($code_t)=0)
			Fnd_Gen_BugAlert(Current method name; "The requested method name ("+$methodName_t+") is not currently supported.")
			ABORT
		End if 
		
		If ($missing_b)
			If (Fnd_Gen_ConfirmHostChanges)  // Only with the developer's agreement
				If (($methodName_t="Fnd_Hook_Shell_Startup") & Bool(Storage.Fnd.Gen.newHost))
					// Not in the template: that is also written into the hooks of existing hosts
					$cr_t:=Char(Carriage return)
					$line_t:="// Open every input form with DIALOG. Included lists need it. Delete this line to use MODIFY RECORD."+$cr_t+"Fnd_IO_UseDialog(True)"
					$code_t:=Replace string($code_t; "▼"+$cr_t; "▼"+$cr_t+$line_t+$cr_t; 1; *)
				End if 
				
				METHOD SET CODE($methodName_t; $code_t; *)  // * applies to host database
				METHOD SET ATTRIBUTE($methodName_t; Attribute invisible; True; Attribute shared; True; *)
				
				Fnd_Gen_RequiredCompilerMethod  // Make sure the combined Compiler_Fnd_HookAndHost method exists too.
			End if 
			
		Else 
			METHOD GET CODE($methodName_t; $existingCode_t; 0; *)  // 0 = no tokens
			$hostSignature_t:=Fnd_Gen_MethodSignature($existingCode_t)
			
			$templateSignature_t:=Fnd_Gen_MethodSignature($code_t)
			
			If (Length($templateSignature_t)=0)
				$templateSignature_t:="()"  // A template that declares nothing receives nothing.
			End if 
			
			Case of 
				: (Length($hostSignature_t)>0)
					If (Compare strings($hostSignature_t; $templateSignature_t; sk char codes)#0)
						$description_t:="declared as "+$hostSignature_t+" but Foundation now calls it as "+$templateSignature_t+". Please update its declaration."
						Fnd_Gen_GeneratedReport($methodName_t; $description_t)
					End if 
					
				: (Compare strings($templateSignature_t; "()"; sk char codes)#0)
					// It declares nothing, so its types may live in a Compiler_ method: it cannot be judged.
					$description_t:="was left unchanged: it declares no parameters, so Foundation cannot tell whether it matches "+$templateSignature_t+". Please check it, and declare its parameters to stop this notice."
					Fnd_Gen_GeneratedReport($methodName_t; $description_t)
			End case 
		End if 
	End if 
End if 
