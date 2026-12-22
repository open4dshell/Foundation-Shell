//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_InputFormResize ({$inFormSize_b : Boolean})

// Called by the Fnd_IO_InputFormMethod to move the inherited buttons around.

// Access: Private

// Parameters:
//   $inFormSize_b : Boolean : True to place them against the form's own size rather than the window's (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 20, 2004
// Modified by Dave Batton on Jan 6, 2005
//   Changed <>Fnd_IO_DisplayNavButtons_b to Fnd_IO_DisplayNavButtons_b.
// Modification : Vincent TOURNIER(12/14/11) use BEST OBJECT SIZE to size the renamed buttons properly
// Modification by John Craig November 27, 2012: to set minimum size of Cancel and Save buttons
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-15 - Optional $inFormSize_b, so On Load can place the buttons before the first draw
// Wayne Stewart, 2026-12-23 - a form object places its buttons against the window from the start
// ----------------------------------------------------

#DECLARE($inFormSize_b : Boolean)

var $winLeft_i; $winTop_i; $winRight_i; $winBottom_i; $winWidth_i; $winHeight_i : Integer
var $left_i; $top_i; $right_i; $bottom_i; $bttnWidth_i; $bttnHeight_i : Integer
var $table_ptr : Pointer

// First, see if the form was inherited. If not, we don't need to do anything.
OBJECT GET COORDINATES(*; "Fnd_IO_OKButton_i"; $bttnLeft_i; $bttnTop_i; $bttnRight_i; $bttnBottom_i)

If (($bttnRight_i>0) | ($bttnBottom_i>0))
	If (($inFormSize_b) & (Fnd.IO.InputForm_o=Null))  // On Load: inside the form's own bounds, which leaves its automatic size alone
		$table_ptr:=Current form table
		If (Is nil pointer($table_ptr))  // A project form
			FORM GET PROPERTIES(Current form name; $winWidth_i; $winHeight_i)
		Else 
			FORM GET PROPERTIES($table_ptr->; Current form name; $winWidth_i; $winHeight_i)
		End if 
	Else 
		// Get the window size. A form object has no named form to ask for a size.
		GET WINDOW RECT($winLeft_i; $winTop_i; $winRight_i; $winBottom_i)
		$winWidth_i:=$winRight_i-$winLeft_i
		$winHeight_i:=$winBottom_i-$winTop_i
	End if 
	
	// Move the OK button.
	OBJECT GET COORDINATES(*; "Fnd_IO_OKButton_i"; $bttnLeft_i; $bttnTop_i; $bttnRight_i; $bttnBottom_i)
	
	// BEGIN Modification : Vincent TOURNIER(14/12/11)
	OBJECT GET BEST SIZE(*; "Fnd_IO_OKButton_i"; $bttnWidth_i; $bttnHeight_i)
	// END Modification : Vincent TOURNIER(14/12/11)
	If ($bttnHeight_i<22)  // [4] Added: John Craig, 11/27/2012, 09:05:35 - OKButton height should not be less than 22 
		$bttnHeight_i:=22
	End if 
	If ($bttnWidth_i<80)  // [5] Added: John Craig, 11/27/2012, 09:05:35 - OKButton width should not be less than 80 
		$bttnWidth_i:=80
	End if 
	
	$right_i:=$winWidth_i-20
	$bottom_i:=$winHeight_i-20
	$left_i:=$right_i-$bttnWidth_i
	$top_i:=$bottom_i-$bttnHeight_i
	OBJECT MOVE(*; "Fnd_IO_OKButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
	
	// Now place the Cancel button.
	OBJECT GET COORDINATES(*; "Fnd_IO_CancelButton_i"; $bttnLeft_i; $bttnTop_i; $bttnRight_i; $bttnBottom_i)
	// BEGIN Modification : Vincent TOURNIER(14/12/11)
	OBJECT GET BEST SIZE(*; "Fnd_IO_CancelButton_i"; $bttnWidth_i; $bttnHeight_i)
	// END Modification : Vincent TOURNIER(14/12/11)
	If ($bttnHeight_i<22)  // [6] Added: John Craig, 11/27/2012, 09:05:35 - CancelButton height should not be less than 22 
		$bttnHeight_i:=22
	End if 
	If ($bttnWidth_i<80)  // [7] Added: John Craig, 11/27/2012, 09:05:35 - CancelButton width should not be less than 80 
		$bttnWidth_i:=80
	End if 
	
	$right_i:=$left_i-12
	$left_i:=$right_i-$bttnWidth_i
	OBJECT MOVE(*; "Fnd_IO_CancelButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
	
	// This stuff is only needed to display the navigation buttons.
	If (Bool(Fnd.IO.DisplayNavButtons_b))  // DB050106 - Fnd_IO_Init is not called here, so Fnd.IO may be Null
		// Place the navigation buttons.
		$left_i:=20
		// $top_i is good as-is.
		
		OBJECT GET BEST SIZE(*; "Fnd_IO_FirstButton_i"; $bttnWidth_i; $bttnHeight_i)
		$right_i:=$left_i+$bttnWidth_i
		$bottom_i:=$top_i+$bttnHeight_i
		OBJECT MOVE(*; "Fnd_IO_FirstButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
		
		OBJECT GET BEST SIZE(*; "Fnd_IO_PrevButton_i"; $bttnWidth_i; $bttnHeight_i)
		$left_i:=$right_i
		$right_i:=$left_i+$bttnWidth_i
		OBJECT MOVE(*; "Fnd_IO_PrevButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
		
		OBJECT GET BEST SIZE(*; "Fnd_IO_NextButton_i"; $bttnWidth_i; $bttnHeight_i)
		$left_i:=$right_i
		$right_i:=$left_i+$bttnWidth_i
		OBJECT MOVE(*; "Fnd_IO_NextButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
		
		OBJECT GET BEST SIZE(*; "Fnd_IO_LastButton_i"; $bttnWidth_i; $bttnHeight_i)
		$left_i:=$right_i
		$right_i:=$left_i+$bttnWidth_i
		OBJECT MOVE(*; "Fnd_IO_LastButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
	End if 
End if 