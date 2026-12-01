//%attributes = {"invisible":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_Redraw

// This redraws the Nav Palette

// Access: Private

// Created by Wayne Stewart (2021-04-04)
// ----------------------------------------------------

var $bottom_i; $left_i; $newHeight_i; $newWidth_i; $right_i; $top_i : Integer


GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i)
$newWidth_i:=Fnd_Nav_WindowWidth
$newHeight_i:=Fnd_Nav_WindowHeight

If ($newHeight_i=0)  // If there are no buttons, close the window.
	CANCEL
	
Else   // Otherwise, resize it.
	// If it's anchored to the right side of the screen, keep it that way.
	If ($right_i=Screen width)
		$left_i:=Screen width-$newWidth_i
		
	Else 
		// Make sure we don't resize it so it's partially offscreen.
		$right_i:=$left_i+$newWidth_i
		If ($right_i>Screen width)
			$left_i:=Screen width-$newWidth_i
			$right_i:=$left_i+$newWidth_i
		End if 
	End if 
	
	$bottom_i:=$top_i+$newHeight_i
	If ($bottom_i>Screen height)
		$top_i:=Screen height-$newHeight_i
		$bottom_i:=$top_i+$newHeight_i
	End if 
	
	SET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i)
End if 