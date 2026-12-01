//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ListWindowRegister ($window_i : Integer; $add_b : Boolean) --> $remaining_i : Integer

// Adds a Fnd_Out list window to, or removes it from, the registry the View Options
//   palette reads (Storage.Fnd.Out.listWindows). Removing a window that is not listed
//   changes nothing. Also clears frontWindow/frontTable when the window removed was the front list.

// Access: Private

// Parameters:
//   $window_i : Integer : The list window's reference number
//   $add_b : Boolean : True to register the window, False to deregister it

// Returns:
//   $remaining_i : Integer : How many list windows are registered afterwards

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($window_i : Integer; $add_b : Boolean)->$remaining_i : Integer

var $index_i : Integer

Use (Storage.Fnd.Out)
	If ($add_b)
		Storage.Fnd.Out.listWindows.push($window_i)
	Else 
		$index_i:=Storage.Fnd.Out.listWindows.indexOf($window_i)
		If ($index_i>=0)
			Storage.Fnd.Out.listWindows.remove($index_i)
		End if 
		If (Storage.Fnd.Out.frontWindow=$window_i)
			Storage.Fnd.Out.frontWindow:=0
			Storage.Fnd.Out.frontTable:=""
		End if 
	End if 
End use 

$remaining_i:=Storage.Fnd.Out.listWindows.length
