//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookReview

// Opens the hook review window (form Fnd_Shell_HookReview) in a process of its own and returns
//   at once; the window is not modal. It lists the hook methods that hold the developer's own
//   code and that Foundation would change (see Fnd_Gen_HookStates), each with its code now beside
//   the code proposed for it (see Fnd_Gen_HookPropose). Keep My Version and Update only mark the
//   highlighted method; OK writes every method marked Update and records every one marked Keep
//   My Version, which is not offered again until Foundation changes its template; Update and Edit
//   writes the highlighted method at once and opens it in the Method Editor. Cancel, Escape and
//   the close box write and record nothing. Every method changed is backed up first (see
//   Fnd_Gen_HookApply). Called while the window is open, brings it to the front.
//   Opens nothing when there is no such method, in a compiled host, or when Foundation is not
//   running in a host.

// Access: Private

// Parameters: None

// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window
// ----------------------------------------------------

var $window_i; $process_i : Integer
var $processName_t; $json_t; $language_t; $key_t : Text
var $states_c : Collection
var $all_o; $strings_o; $form_o; $state_o : Object

$processName_t:="$Fnd_Gen_HookReview"

If (Current process name#$processName_t)
	$process_i:=New process(Current method name; 0; $processName_t; *)  // One review window at a time
	BRING TO FRONT($process_i)
	
Else 
	Fnd_Gen_Init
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
			$state_o.status:=""
		End for each 
		
		$form_o:=New object("states"; $states_c; "current"; $states_c[0]; "strings"; $strings_o; "index"; 1)
		
		$window_i:=Open form window("Fnd_Shell_HookReview"; Plain form window; Horizontally centered; Vertically centered)
		DIALOG("Fnd_Shell_HookReview"; $form_o)
		CLOSE WINDOW  // No reference: one raises error 69 for a window opened by Open form window
	End if 
End if 
