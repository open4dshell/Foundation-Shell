//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookReviewAct ($action_t : Text)

// Does what the hook review window (form Fnd_Shell_HookReview) asks, on the hook selected in
//   the list. Call it from that form only. $action_t is:
//     "show"       : display the selected hook and set the buttons
//     "keep"       : Keep My Version: mark the hook "keep"; nothing is written or recorded yet
//     "update"     : Update: mark the hook "update"; nothing is written yet. Not available for a
//                    hook whose proposal has the developer's code commented out (commentedOut)
//     "merge"      : Merge by Hand: the one action at once. Unless the hook or the temporary
//                    method is open in the Method Editor, asks, then writes Foundation's template
//                    into the hook, with the developer's code in a temporary method, and opens
//                    both side by side (see Fnd_Gen_HookMerge); Cancel does not undo it. One hook
//                    at a time. The hook's status is "Needs your code" until both windows are
//                    closed, then "Merged"
//     "ok"         : OK: write every hook marked "update" and record, in the update record's
//                    hooksNotUpdated, every hook marked "keep", so it is not offered again until
//                    Foundation changes its template (see Fnd_Gen_HookStates). Hooks not decided
//                    are left alone. First finishes every hook being merged, if its Method Editor
//                    windows are closed (a hook still open, or one with no code of the developer's
//                    after confirmation, keeps the window open). Closes the window (ACCEPT) if
//                    every write succeeded; if one failed, says which, and leaves the window open
//     "open"       : open the selected hook in the Method Editor, at any stage; nothing is
//                    written or marked
//     "activate"   : the window has come to the front: read every hook again, and treat one
//                    changed in the meantime as dealt with; finish a merge whose two Method
//                    Editor windows have been closed
//   Cancel and the close box need no action: nothing is written or recorded. A write goes
//   through Fnd_Gen_HookApply, which backs the hook up first. After Keep My Version or Update
//   the next hook still undecided is selected. A hook that has been dealt with shows the same
//   code on both sides, and its buttons are disabled. Update is also disabled for a hook with
//   its code commented out, or whose code uses $0 or $1 where the template has a #DECLARE.

// Access: Private

// Parameters:
//   $action_t : Text : show, keep, update, merge, ok, open or activate

// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window
// Wayne Stewart (Claude), 2026-12-02 - Update and Edit replaced by Merge by Hand; finishes merges on activate and OK
// Wayne Stewart (Claude), 2026-12-03 - Merge confirmation offers "Don't Tell Me Again" for the rest of the review
// Wayne Stewart (Claude), 2026-12-03 - A merge left with an empty gap asks whether to finish it when the window comes back, not only at OK
// ----------------------------------------------------

#DECLARE($action_t : Text)

var $count_i; $oldIndex_i; $index_i; $i; $probe_i; $answer_i : Integer
var $url_t; $code_t; $oldHandler_t; $before_t; $names_t; $result_t; $mergingName_t : Text
var $reshow_b; $changeable_b; $closing_b; $opened_b; $notFinished_b; $blocked_b : Boolean
var $state_o; $each_o; $record_o : Object
var $failed_c; $kept_c; $open_c : Collection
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
			
			// A merge whose two windows have been closed is finished
			For each ($each_o; Form.states)
				
				If ($each_o.decision="merging")
					$result_t:=Fnd_Gen_HookMerge($each_o; "finish")
					
					// Nothing pasted, perhaps because Foundation's version needs nothing: asked once here, again at OK
					If (($result_t="empty") && Not(Bool($each_o.emptyAsked)))
						$each_o.emptyAsked:=True  // Set first: closing the confirmation brings the window to the front again
						CONFIRM(Replace string(Form.strings.hookMergeEmpty; "{{name}}"; $each_o.name; *))
						
						If (OK=1)
							$result_t:=Fnd_Gen_HookMerge($each_o; "strip")
						End if 
					End if 
					
					If ($result_t="finished")
						$each_o.decision:="merged"
						$each_o.status:=String(Form.strings.hookDecision_merged)
						$code_t:=""
						$oldHandler_t:=Method called on error
						ON ERR CALL("Fnd_Gen_SilentError")
						METHOD GET CODE($each_o.name; $code_t; 0; *)
						ON ERR CALL($oldHandler_t)
						$each_o.hostText:=$code_t
						$reshow_b:=($reshow_b || ($each_o.name=$state_o.name))
					End if 
				End if 
			End for each 
			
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
			
		: (($action_t="merge") && $changeable_b)
			$mergingName_t:=""
			
			For each ($each_o; Form.states)
				
				If ($each_o.decision="merging")
					$mergingName_t:=$each_o.name
				End if 
			End for each 
			
			If ($mergingName_t#"")
				ALERT(Replace string(Form.strings.hookMergeOneAtATime; "{{name}}"; $mergingName_t; *))
				
			Else 
				$answer_i:=1
				
				If (Not(Bool(Form.skipMergeConfirm)))
					Fnd_Dlg_SetText(Replace string(Form.strings.hookConfirmMerge; "{{name}}"; $state_o.name; *))
					Fnd_Dlg_SetButtons("*"; "*"; Form.strings.hookMergeDontAsk)
					$answer_i:=Fnd_Dlg_Display  // 1 OK, 0 Cancel, 2 OK and don't ask again during this review
					
					If ($answer_i=2)
						Form.skipMergeConfirm:=True
						$answer_i:=1
					End if 
				End if 
				
				If ($answer_i=1)
					$result_t:=Fnd_Gen_HookMerge($state_o; "open")  // Opens the two windows itself
					
					Case of 
						: ($result_t="opened")
							$state_o.decision:="merging"
							$code_t:=""
							$oldHandler_t:=Method called on error
							ON ERR CALL("Fnd_Gen_SilentError")
							METHOD GET CODE($state_o.name; $code_t; 0; *)
							ON ERR CALL($oldHandler_t)
							$state_o.hostText:=$code_t
							Form.tempUsed:=True
							
						: ($result_t="busy")
							ALERT(Replace string(Form.strings.hookMergeCloseFirst; "{{name}}"; $state_o.name; *))
							
						Else 
							ALERT(Replace string(Form.strings.hookNotWritten; "{{name}}"; $state_o.name; *))
					End case 
				End if 
			End if 
			
		: ($action_t="ok")
			$failed_c:=New collection
			$kept_c:=New collection
			$open_c:=New collection
			$reshow_b:=True
			
			// Hooks being merged are finished first
			For each ($each_o; Form.states)
				
				If ($each_o.decision="merging")
					$result_t:=Fnd_Gen_HookMerge($each_o; "finish")
					
					If ($result_t="empty")
						CONFIRM(Replace string(Form.strings.hookMergeEmpty; "{{name}}"; $each_o.name; *))
						
						If (OK=1)
							$result_t:=Fnd_Gen_HookMerge($each_o; "strip")
							
						Else 
							$notFinished_b:=True
						End if 
					End if 
					
					Case of 
						: ($result_t="finished")
							$each_o.decision:="merged"
							$each_o.status:=String(Form.strings.hookDecision_merged)
							
						: ($result_t="open")
							$open_c.push($each_o.name)
					End case 
				End if 
			End for each 
			
			If ($open_c.length>0)
				ALERT(Replace string(Form.strings.hookMergeStillOpen; "{{names}}"; $open_c.join(", "); *))
			End if 
			
			For each ($each_o; Form.states)
				
				Case of 
					: (($open_c.length>0) || $notFinished_b)
						// Not proceeding: the window stays open
						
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
			
			If (($open_c.length=0) && Not($notFinished_b) && ($failed_c.length=0))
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
				
				If ($failed_c.length>0)
					$names_t:=$failed_c.join(", ")
					ALERT(Replace string(Form.strings.hookNotWrittenList; "{{names}}"; $names_t; *))
				End if 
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
		
		// Update is not offered where the old code uses $0 or $1 and the template has a #DECLARE
		$blocked_b:=(($state_o.warnings#Null) && ($state_o.warnings.query("code = :1"; "params").length>0) && (Position("#DECLARE"; String($state_o.currentText))>0))
		OBJECT SET ENABLED(*; "btnUpdate"; $changeable_b && (Not(Bool($state_o.commentedOut))) && Not($blocked_b))
		OBJECT SET ENABLED(*; "btnMerge"; $changeable_b)
	End if 
End if 
