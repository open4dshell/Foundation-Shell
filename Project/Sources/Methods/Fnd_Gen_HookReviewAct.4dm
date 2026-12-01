//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookReviewAct ($action_t : Text)

// Does what the hook review window (form Fnd_Shell_HookReview) asks, on the hook selected in
//   the list. Call it from that form only. $action_t is:
//     "show"       : display the selected hook and set the buttons
//     "keep"       : Keep My Version: mark the hook "keep"; nothing is written or recorded yet
//     "update"     : Update: mark the hook "update"; nothing is written yet. Not available for a
//                    hook whose proposal has the developer's code commented out (commentedOut)
//     "updateedit" : Update and Edit: the one action at once. Unless the hook is open in the
//                    Method Editor (see Fnd_Gen_HookIsOpen), asks, then writes the proposed code
//                    and opens the hook in the Method Editor; Cancel does not undo it
//     "ok"         : OK: write every hook marked "update" and record, in the update record's
//                    hooksNotUpdated, every hook marked "keep", so it is not offered again until
//                    Foundation changes its template (see Fnd_Gen_HookStates). Hooks not decided
//                    are left alone. Closes the window (ACCEPT) if every write succeeded; if
//                    one failed, says which, and leaves the window open
//     "open"       : open the selected hook in the Method Editor, at any stage; nothing is
//                    written or marked
//     "activate"   : the window has come to the front: read every hook again, and treat one
//                    changed in the meantime as dealt with
//   Cancel and the close box need no action: nothing is written or recorded. A write goes
//   through Fnd_Gen_HookApply, which backs the hook up first. After Keep My Version or Update
//   the next hook still undecided is selected. A hook that has been dealt with shows the same
//   code on both sides, and its three buttons are disabled.

// Access: Private

// Parameters:
//   $action_t : Text : show, keep, update, updateedit, ok, open or activate

// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window
// ----------------------------------------------------

#DECLARE($action_t : Text)

var $count_i; $oldIndex_i; $index_i; $i; $probe_i : Integer
var $url_t; $code_t; $oldHandler_t; $before_t; $names_t : Text
var $reshow_b; $changeable_b; $closing_b; $opened_b : Boolean
var $state_o; $each_o; $record_o : Object
var $failed_c; $kept_c : Collection
var $page_file : 4D.File

$count_i:=Form.states.length
$oldIndex_i:=Num(Form.index)

If (($count_i>0) && ($oldIndex_i<1))
	$oldIndex_i:=1  // Nothing selected yet
End if 

$index_i:=$oldIndex_i

If ($count_i>0)
	$state_o:=Form.states[$oldIndex_i-1]
	$before_t:=$state_o.decision
	$reshow_b:=($action_t="show")
	$changeable_b:=(($state_o.decision="") || ($state_o.decision="keep") || ($state_o.decision="update"))
	
	Case of 
		: ($action_t="open")
			$opened_b:=True
			
		: ($action_t="activate")
			
			For each ($each_o; Form.states)
				$code_t:=""
				$oldHandler_t:=Method called on error
				ON ERR CALL("Fnd_Gen_SilentError")
				METHOD GET CODE($each_o.name; $code_t; 0; *)
				ON ERR CALL($oldHandler_t)
				
				If ((Length($code_t)>0) && (Compare strings(Fnd_Gen_HookNormalise($code_t); Fnd_Gen_HookNormalise($each_o.hostText); sk char codes)#0))
					$each_o.hostText:=$code_t
					$reshow_b:=($reshow_b || ($each_o.name=$state_o.name))
					
					If (($each_o.decision="") || ($each_o.decision="keep") || ($each_o.decision="update"))
						$each_o.decision:="edited"  // Changed in the Method Editor without this window's help
						$each_o.status:=String(Form.strings.hookDecision_edited)
					End if 
				End if 
				
			End for each 
			
		: (($action_t="keep") && $changeable_b)
			$state_o.decision:="keep"
			
		: (($action_t="update") && $changeable_b && (Not(Bool($state_o.commentedOut))))
			$state_o.decision:="update"
			
		: (($action_t="updateedit") && $changeable_b)
			
			If (Fnd_Gen_HookIsOpen($state_o.name))
				ALERT(Replace string(Form.strings.hookCloseFirst; "{{name}}"; $state_o.name; *))
				
			Else 
				CONFIRM(Replace string(Form.strings.hookConfirmNow; "{{name}}"; $state_o.name; *))
				
				If (OK=1)
					
					If (Fnd_Gen_HookApply($state_o; "proposed"))
						$state_o.decision:="updated"
						$state_o.hostText:=$state_o.proposedText
						$opened_b:=True
						
					Else 
						ALERT(Replace string(Form.strings.hookNotWritten; "{{name}}"; $state_o.name; *))
					End if 
				End if 
			End if 
			
		: ($action_t="ok")
			$failed_c:=New collection
			$kept_c:=New collection
			$reshow_b:=True
			
			For each ($each_o; Form.states)
				
				Case of 
					: ($each_o.decision="update")
						
						If ((Not(Fnd_Gen_HookIsOpen($each_o.name))) && Fnd_Gen_HookApply($each_o; "proposed"))
							$each_o.decision:="updated"
							$each_o.hostText:=$each_o.proposedText
							$each_o.status:=String(Form.strings.hookDecision_updated)
							
						Else 
							$each_o.status:=String(Form.strings.hookStatus_failed)
							$failed_c.push($each_o.name)
						End if 
						
					: ($each_o.decision="keep")
						$kept_c.push($each_o)
				End case 
				
			End for each 
			
			If ($failed_c.length=0)
				// Recorded only now, so a Cancel after a failed OK leaves no trace of the Keep choices
				If ($kept_c.length>0)
					$record_o:=Fnd_Gen_UpdateRecord
				
					If ($record_o=Null)
						$record_o:=New object
					End if 
				
					If ($record_o.hooksNotUpdated=Null)
						$record_o.hooksNotUpdated:=New object
					End if 
				
					For each ($each_o; $kept_c)
						$record_o.hooksNotUpdated[$each_o.name]:=$each_o.currentRelease
					End for each 
				
					Fnd_Gen_UpdateRecord($record_o)
				End if 
			
				$closing_b:=True
				ACCEPT
				
			Else 
				$names_t:=$failed_c.join(", ")
				ALERT(Replace string(Form.strings.hookNotWrittenList; "{{names}}"; $names_t; *))
			End if 
	End case 
	
	If ($closing_b=False)
		
		If ($opened_b)
			$oldHandler_t:=Method called on error
			ON ERR CALL("Fnd_Gen_SilentError")
			METHOD OPEN PATH($state_o.name; *)  // * : the host's method, from the component
			ON ERR CALL($oldHandler_t)
		End if 
		
		If ($state_o.decision#$before_t)
			$state_o.status:=String(Form.strings["hookDecision_"+$state_o.decision])
			$reshow_b:=True
			
			// After Keep My Version or Update, on to the next hook still undecided, if there is one
			If (($action_t="keep") || ($action_t="update"))
				For ($i; 1; $count_i-1)
					$probe_i:=(($oldIndex_i-1+$i)%$count_i)+1
					
					If (($index_i=$oldIndex_i) && (Form.states[$probe_i-1].decision=""))
						$index_i:=$probe_i
					End if 
				End for 
			End if 
		End if 
		
		Form.states:=Form.states  // Reassigned so the list box redraws the Status column
		Form.index:=$index_i
		Form.current:=Form.states[$index_i-1]
		$state_o:=Form.current
		
		If ($index_i#$oldIndex_i)
			LISTBOX SELECT ROW(*; "stateList"; $index_i)
		End if 
		
		If ($reshow_b || ($index_i#$oldIndex_i))
			// A page of its own for each hook, loaded from a file (see the Fnd_Shell_Installer form method)
			$page_file:=Folder(Temporary folder; fk platform path).file("Fnd_Shell_HookReview_"+$state_o.name+".html")
			$page_file.setText(Fnd_Gen_HookReviewPage($state_o; Form.strings); "UTF-8")
			
			$url_t:=Convert path system to POSIX($page_file.platformPath; *)
			
			If ($url_t#"/@")  // Windows gives C:/..., which needs the third slash
				$url_t:="/"+$url_t
			End if 
			
			WA OPEN URL(*; "reviewWeb"; "file://"+$url_t)
		End if 
		
		$changeable_b:=(($state_o.decision="") || ($state_o.decision="keep") || ($state_o.decision="update"))
		OBJECT SET ENABLED(*; "btnKeep"; $changeable_b)
		OBJECT SET ENABLED(*; "btnUpdate"; $changeable_b && (Not(Bool($state_o.commentedOut))))
		OBJECT SET ENABLED(*; "btnUpdateEdit"; $changeable_b)
	End if 
End if 
