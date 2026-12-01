//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookStates --> Collection

// Classifies every Foundation hook method the host already has (see Fnd_Gen_HookUpdate) and
//   returns those Foundation would change. A result with an offer of "replace" is a hook the
//   developer never edited. Each other result holds the developer's code and carries the code
//   proposed for it (see Fnd_Gen_HookPropose); it is left out if the proposal is what the hook
//   already holds, or if the developer chose Keep My Version for it at this release of its template
//   (hooksNotUpdated in the record Fnd_Gen_UpdateRecord reads). Reads only; nothing is written.
//   Returns an empty collection in a compiled host or when Foundation is not running in a host.

// Access: Private

// Parameters: None

// Returns:
//   $states_c : Collection : The Fnd_Gen_HookUpdate results Foundation would change

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE()->$states_c : Collection

var $oldHandler_t; $code_t : Text
var $wanted_b : Boolean
var $item_o; $update_o; $record_o : Object

$states_c:=New collection

If (Fnd_Gen_RunningInHost && (Not(Is compiled mode(*))))
	$record_o:=Fnd_Gen_UpdateRecord
	
	For each ($item_o; Fnd_Gen_InstallerItems.query("kind = :1"; "hook"))
		
		If (Fnd_Shell_DoesMethodExist($item_o.name)>0)
			$code_t:=""
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			METHOD GET CODE($item_o.name; $code_t; 0; *)  // 0 = no tokens; * reaches the host from the component
			ON ERR CALL($oldHandler_t)
			
			If (Length($code_t)>0)
				$update_o:=Fnd_Gen_HookUpdate($item_o.name; $code_t)
				$wanted_b:=($update_o.offer#"none")
				
				If ($wanted_b && ($update_o.offer#"replace"))
					Fnd_Gen_HookPropose($update_o)
					$wanted_b:=(Compare strings(Fnd_Gen_HookNormalise($update_o.proposedText); Fnd_Gen_HookNormalise($code_t); sk char codes)#0)
					
					If ($wanted_b && ($record_o#Null) && ($record_o.hooksNotUpdated#Null))
						$wanted_b:=(Compare strings(String($record_o.hooksNotUpdated[$item_o.name]); String($update_o.currentRelease); sk char codes)#0)
					End if 
				End if 
				
				If ($wanted_b)
					$states_c.push($update_o)
				End if 
			End if 
		End if 
		
	End for each 
End if 
