//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Wnd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Wnd_BringToFront ($windowID_i : Integer)

// Pass a window ID and that window is brought to the
// front, a more precise version than bringing an entire
// process to the front. If the window's process is hidden
// it is shown first. Does nothing when the window
// does not exist.

// Access: Shared

// Parameters:
//   $windowID_i : Integer : A Window ID

// Created by Wayne Stewart on 2026-08-17
// ----------------------------------------------------

#DECLARE($windowID_i : Integer)

var $left_i; $top_i; $right_i; $bottom_i; $processNumber_i : Integer

$processNumber_i:=Window process($windowID_i)  // 0 when the window does not exist

If ($processNumber_i>0)
	SHOW PROCESS($processNumber_i)  // No effect on a process that is already showing; SET WINDOW RECT does nothing while it is hidden.
	GET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowID_i)
	SET WINDOW RECT($left_i; $top_i; $right_i; $bottom_i; $windowID_i)
End if 
