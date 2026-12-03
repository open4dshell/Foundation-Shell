//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookReview

// Opens the hook review window (form Fnd_Shell_HookReview) in a process of its own and returns
//   at once; the window is not modal. It lists the hook methods that hold the developer's own
//   code and that Foundation would change (see Fnd_Gen_HookStates), each with its code now beside
//   the code proposed for it (see Fnd_Gen_HookPropose). Keep My Version and Update only mark the
//   highlighted method; OK writes every method marked Update and records every one marked Keep
//   My Version, which is not offered again until Foundation changes its template; Merge by Hand
//   writes the highlighted method at once and opens it beside a temporary copy of the developer's
//   code (see Fnd_Gen_HookMerge). When the window closes, the temporary method is deleted unless
//   a merge is unfinished, which is reported. Cancel, Escape and the close box write and record
//   nothing more. Every method changed is backed up first (see
//   Fnd_Gen_HookApply). Called while the window is open, brings it to the front.
//   Opens nothing when there is no such method, in a compiled host, or when Foundation is not
//   running in a host.

// Access: Private

// Parameters: None

// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window
// Wayne Stewart (Claude), 2026-12-02 - Initial status says which hooks need Merge by Hand; the temporary merge method is cleaned up on close
// Wayne Stewart (Claude), 2026-12-03 - The review process has Foundation's menu bar, so its text can be copied, and a Window menu item
// ----------------------------------------------------

var $window_i; $process_i : Integer
var $processName_t; $json_t; $language_t; $key_t; $names_t; $result_t : Text
var $states_c; $merging_c : Collection
var $all_o; $strings_o; $form_o; $state_o : Object

$processName_t:="$Fnd_Gen_HookReview"

If (Current process name#$processName_t)
	$process_i:=New process(Current method name; 0; $processName_t; *)  // One review window at a time
	BRING TO FRONT($process_i)
	
Else 
	Fnd_Gen_Init
	Fnd_Gen_MenuBar  // A process has no menu bar of its own: without it there is no Edit menu, so no copying from the window
	Fnd_Shell_ExcludeFromQuit($processName_t)
	
	$states_c:=Fnd_Gen_HookStates.query("offer # :1"; "replace").orderBy("name asc")
	
	If ($states_c.length>0)
		// All the languages in one file; English fills any string a language lacks
		$json_t:=File("/RESOURCES/Fnd_Shell_Installer/strings.json").getText("UTF-8")
		$all_o:=JSON Parse($json_t)
		$strings_o:=OB Copy($all_o.en)
		$language_t:=Lowercase(Substring(Get database localization(User system localization); 1; 2))
		
		If (($language_t#"en") && ($all_o[$language_t]#Null))
			For each ($key_t; $all_o[$language_t])
				$strings_o[$key_t]:=$all_o[$language_t][$key_t]
			End for each 
		End if 
		
		$strings_o.lang:=$language_t
		
		For each ($state_o; $states_c)
			$state_o.decision:=""
			$state_o.status:=String($strings_o.hookStatus_toReview)
			
			// Update is not offered for these, so the status says what to do
			If (Bool($state_o.commentedOut) || (($state_o.warnings#Null) && ($state_o.warnings.query("code = :1"; "params").length>0) && (Position("#DECLARE"; String($state_o.currentText))>0)))
				$state_o.status:=String($strings_o.hookStatus_mergeByHand)
			End if 
		End for each 
		
		$form_o:=New object("states"; $states_c; "current"; $states_c[0]; "strings"; $strings_o; "index"; 1)
		$form_o.tempUsed:=False
		$form_o.skipMergeConfirm:=False
		
		$window_i:=Open form window("Fnd_Shell_HookReview"; Plain form window; Horizontally centered; Vertically centered)
		Fnd_Menu_Window_Add(String($strings_o.hookReviewTitle))
		DIALOG("Fnd_Shell_HookReview"; $form_o)
		Fnd_Menu_Window_Remove
		CLOSE WINDOW  // No reference: one raises error 69 for a window opened by Open form window
		
		$merging_c:=$states_c.query("decision = :1"; "merging")
		
		If ($merging_c.length>0)
			$names_t:=$merging_c.extract("name").join(", ")
			ALERT(Replace string($strings_o.hookMergeUnfinished; "{{names}}"; $names_t; *))
			
		Else 
			
			If (Bool($form_o.tempUsed))
				$result_t:=Fnd_Gen_HookMerge(Null; "cleanup")
				
				If (($result_t="manual") || ($result_t="open"))
					ALERT(String($strings_o.hookTempDeleteByHand))
				End if 
			End if 
		End if 
	End if 
End if 
