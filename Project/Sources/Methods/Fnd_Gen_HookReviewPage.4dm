//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookReviewPage ($state_o : Object; $strings_o : Object) --> Text

// Builds the HTML page the hook review window shows for one hook: its name, one line saying
//   what Foundation changed, anything to check before accepting, then the hook's code now on
//   the left and the code proposed for it on the right, with the differences marked. For a
//   hook already dealt with (decision "updated", "edited", "merging" or "merged") both sides are
//   the code as it is now. The page is Resources/Fnd_Shell_Installer/review.html with diff.css. $state_o is a
//   result of Fnd_Gen_HookUpdate that Fnd_Gen_HookPropose has completed, optionally with a
//   decision ("keep", "update", "updated", "edited", "merging" or "merged"); a hook whose proposal has the developer's code
//   commented out carries the "commented" warning, and its lines are matched with their comment
//   marks removed (Fnd_Gen_HookUncommentKeys), so the host's code lines up with its commented copy; $strings_o is the installer's strings (Resources/Fnd_Shell_Installer/strings.json)
//   with the language code in lang.

// Access: Private

// Parameters:
//   $state_o   : Object : A result of Fnd_Gen_HookUpdate with its proposal, and decision (text, optional)
//   $strings_o : Object : The installer strings, plus lang

// Returns:
//   $html_t : Text : The page

// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window
// Wayne Stewart (Claude), 2026-12-02 - Decisions "merging" and "merged" show the hook as it is now
// ----------------------------------------------------

#DECLARE($state_o : Object; $strings_o : Object)->$html_t : Text

var $body_t; $verdict_t; $decision_t; $item_t; $line_t : Text
var $done_b : Boolean
var $hostLines_c; $hostKeys_c; $afterLines_c; $afterKeys_c : Collection
var $warning_o : Object

$decision_t:=String($state_o.decision)
$done_b:=(($decision_t="updated") || ($decision_t="edited") || ($decision_t="merging") || ($decision_t="merged"))

$hostLines_c:=Fnd_Gen_HookLines($state_o.hostText)
$hostKeys_c:=Fnd_Gen_HookLines($state_o.hostText; True)

If ($done_b)
	$afterLines_c:=$hostLines_c
	$afterKeys_c:=$hostKeys_c
	
Else 
	$afterLines_c:=Fnd_Gen_HookLines(String($state_o.proposedText))
	$afterKeys_c:=Fnd_Gen_HookLines(String($state_o.proposedText); True)
End if 

If (Bool($state_o.commentedOut) && Not($done_b))
	$hostKeys_c:=Fnd_Gen_HookUncommentKeys($hostKeys_c)
	$afterKeys_c:=Fnd_Gen_HookUncommentKeys($afterKeys_c)
End if 

Case of 
	: ($decision_t="merging")
		$verdict_t:=$strings_o.hookVerdict_merging
		
	: ($done_b)
		$verdict_t:=$strings_o.hookVerdict_done
		
	: ($decision_t="keep")
		$verdict_t:=$strings_o.hookVerdict_keep
		
	: ($decision_t="update")
		$verdict_t:=$strings_o.hookVerdict_update
		
	: (Length(String($state_o.baseText))=0)
		$verdict_t:=$strings_o.hookVerdict_unknown
		
	: (Bool($state_o.commentsOnly))
		$verdict_t:=$strings_o.hookVerdict_comments
		
	Else 
		$verdict_t:=$strings_o.hookVerdict_code
End case 

$body_t:="<h2>"+Fnd_Gen_DiffEsc(String($state_o.name))+"</h2><p class=\"status\">"+Fnd_Gen_DiffEsc($verdict_t)+"</p>"

If (Not($done_b))
	
	If (($state_o.warnings#Null) && ($state_o.warnings.length>0))
		$body_t:=$body_t+"<ul class=\"warn\">"
		
		For each ($warning_o; $state_o.warnings)
			$item_t:=Fnd_Gen_DiffEsc(String($strings_o["hookWarn_"+$warning_o.code]))
			
			For each ($line_t; Split string(String($warning_o.detail); Char(Line feed); sk ignore empty strings))
				$item_t:=$item_t+"<br><code>"+Fnd_Gen_DiffEsc($line_t)+"</code>"
			End for each 
			
			$body_t:=$body_t+"<li>"+$item_t+"</li>"
		End for each 
		
		$body_t:=$body_t+"</ul>"
	End if 
	
	$body_t:=$body_t+"<p class=\"status\">"+Fnd_Gen_DiffEsc($strings_o.hookBackupNote)+"</p>"
End if 

$body_t:=$body_t+Fnd_Gen_DiffHtml($hostLines_c; $afterLines_c; $strings_o.hookLabelNow; $strings_o.hookLabelAfter; New object("a"; $hostKeys_c; "b"; $afterKeys_c))

$html_t:=File("/RESOURCES/Fnd_Shell_Installer/review.html").getText("UTF-8")
$html_t:=Replace string($html_t; "{{lang}}"; Fnd_Gen_DiffEsc(String($strings_o.lang)); *)
$html_t:=Replace string($html_t; "{{diffcss}}"; File("/RESOURCES/Fnd_Shell_Installer/diff.css").getText("UTF-8"); *)

// Last, so that a placeholder written in a hook's code is not taken for one
$html_t:=Replace string($html_t; "{{body}}"; $body_t; *)
