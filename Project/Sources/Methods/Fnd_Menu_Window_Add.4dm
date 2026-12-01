//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_Window_Add ({item text {; prime}})

// Adds the current form window to the Window menu, and to Close All Windows. If no title
//   is specified, the current window title is used. Call it after opening the window.
// The prime window is the one whose closing lets the process method carry on: the window
//   opened just before a blocking DIALOG (without *), ADD RECORD, MODIFY RECORD,
//   MODIFY SELECTION or DISPLAY SELECTION. Close All closes it last of its process.
//   Left out, a window added from process-method level, before the blocking call, is
//   taken to be prime, and one added from inside a running form is not.
//   Pass False for a window opened with DIALOG(...; *) from process-method level, because
//   the process carries on after it. Pass True to claim prime from inside a form.
//   See Fnd_Wnd_Register.

// Access: Shared

// Parameters: 
//   $inItemText_i : Text : The item text to add to the menu (optional)
//   $prime_b : Boolean : Is this the process's prime window? (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 15, 2003
// Modified by Dave Batton on May 23, 2004
//   Moved the Fnd_Menu_MenuBar and now pass the optional * parameter.
// Modified by Dave Batton on Jan 30, 2005
//   Now calls the Fnd_Wnd_SendCloseRequests if the Fnd_Wnd component is available.
// Modified by Dave Batton on Mar 16, 2006
//   Changed the timeout value to use the new variable rather than being hard-coded.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inItemText_i : Text; $prime_b : Boolean)

var $itemText_i : Text
var $window_i; $numberOfParameters_i : Integer
var $options_o : Object

$numberOfParameters_i:=Count parameters

If (($numberOfParameters_i>=1) && ($inItemText_i#""))
	$itemText_i:=$inItemText_i
Else 
	$itemText_i:=Get window title
End if 

Fnd_Menu_Init

$window_i:=Current form window

If ($window_i=0)
	$window_i:=Fnd_Wnd_GetProcessWindowRef(Current process)
End if 

If ($window_i#0)
	$options_o:=New object("title"; $itemText_i; "inMenu"; True; "closeable"; True)
	
	If ($numberOfParameters_i>=2)
		$options_o.prime:=$prime_b
	End if 
	
	Fnd_Wnd_Register($window_i; $options_o)
End if 

Fnd_Menu_MenuBar("*")
