// Form.states, Form.current, Form.index and Form.strings are set by Fnd_Gen_HookReview; every click goes to Fnd_Gen_HookReviewAct except Cancel (and Escape), which is the form's cancel action.
// Created by Wayne Stewart (Claude) on 2026-11-27, after Dani Beaubien's CodeAnalysis method-differences window

var $okLeft_i; $cancelLeft_i; $top_i; $right_i; $bottom_i; $left_i; $screenWidth_i; $screenHeight_i; $width_i; $height_i : Integer

Case of 
	: (Form event code=On Load)
		SET WINDOW TITLE(Form.strings.hookReviewTitle)
		
		OBJECT SET TITLE(*; "hdrMethod"; Form.strings.hookReviewMethod)
		OBJECT SET TITLE(*; "hdrStatus"; Form.strings.hookReviewStatus)
		OBJECT SET TITLE(*; "btnKeep"; Form.strings.hookKeep)
		OBJECT SET TITLE(*; "btnUpdate"; Form.strings.hookUpdate)
		OBJECT SET TITLE(*; "btnMerge"; Form.strings.hookMerge)
		OBJECT SET TITLE(*; "btnOpenMethod"; Form.strings.hookOpen)
		OBJECT SET TITLE(*; "btnCancel"; Form.strings.hookCancel)
		OBJECT SET TITLE(*; "btnOK"; Form.strings.hookOK)
		
		// Cancel then OK on a Mac, OK then Cancel on Windows
		If (Is Windows)
			OBJECT GET COORDINATES(*; "btnOK"; $okLeft_i; $top_i; $right_i; $bottom_i)
			OBJECT GET COORDINATES(*; "btnCancel"; $cancelLeft_i; $top_i; $right_i; $bottom_i)
			OBJECT MOVE(*; "btnOK"; $cancelLeft_i-$okLeft_i; 0)
			OBJECT MOVE(*; "btnCancel"; $okLeft_i-$cancelLeft_i; 0)
		End if 
		
		// Opens at about 80% of the main screen, so a long hook shows without scrolling
		$screenWidth_i:=Screen width
		$screenHeight_i:=Screen height-Menu bar height
		$width_i:=Round($screenWidth_i*0.8; 0)
		$height_i:=Round($screenHeight_i*0.8; 0)
		
		If ($width_i>($screenWidth_i-40))
			$width_i:=$screenWidth_i-40
		End if 
		
		If ($height_i>($screenHeight_i-80))
			$height_i:=$screenHeight_i-80
		End if 
		
		If ($width_i<900)
			$width_i:=900  // The form's own minimum
		End if 
		
		If ($height_i<480)
			$height_i:=480
		End if 
		
		GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i)
		RESIZE FORM WINDOW($width_i-($right_i-$left_i); $height_i-($bottom_i-$top_i))
		$left_i:=Round(($screenWidth_i-$width_i)/2; 0)
		$top_i:=Round(($screenHeight_i-$height_i)/2; 0)
		
		If ($top_i<40)
			$top_i:=40  // Clear of the title bar
		End if 
		
		$top_i:=$top_i+Menu bar height
		SET WINDOW RECT($left_i; $top_i; $left_i+$width_i; $top_i+$height_i)
		BRING TO FRONT(Current process)
		
		// Selects the first hook and shows it; the pages are local files for the reason given in the Fnd_Shell_Installer form method
		LISTBOX SELECT ROW(*; "stateList"; 1)
		Fnd_Gen_HookReviewAct("show")
		
	: (Form event code=On Activate)
		Fnd_Gen_HookReviewAct("activate")  // Back from the Method Editor, perhaps
End case 
