//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_Window_Remove ({window or process number})

// Takes a window off the Window menu. It stays open, and stays in Close All Windows.
//   With no parameter, the current process's most recently added window is removed.
//   A parameter that is a window reference removes that window; any other number is
//   taken as a process number and removes all of that process's windows.

// Access: Shared

// Parameters: 
//   $inNumber_i : Longint : Window reference or process number (optional)

// Returns: Nothing

// Created by Dave Batton on Sep 15, 2003
// Modified by Dave Batton on May 23, 2004
//   Moved the Fnd_Menu_MenuBar and now pass the optional * parameter.
// Modified by Dave Batton on Mar 16, 2006
//   Changed the timeout value to use the new variable rather than being hard-coded.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inNumber_i : Integer)

var $i : Integer
var $done_b; $isWindow_b : Boolean
var $entry_o : Object

Fnd_Menu_Init
Fnd_Wnd_Init

Use (Storage.Fnd.Wnd.windows)
	Fnd_Wnd_Purge
	
	If (Count parameters=0)
		// The most recently registered live entry of this process that is still in the menu.
		For ($i; Storage.Fnd.Wnd.windows.length-1; 0; -1)
			$entry_o:=Storage.Fnd.Wnd.windows[$i]
			
			If ((Not($done_b)) && ($entry_o.process=Current process) && Bool($entry_o.inMenu))
				$entry_o.inMenu:=False
				$done_b:=True
			End if 
		End for 
		
	Else 
		For ($i; 0; Storage.Fnd.Wnd.windows.length-1)
			If (Storage.Fnd.Wnd.windows[$i].window=$inNumber_i)
				$isWindow_b:=True
			End if 
		End for 
		
		For ($i; 0; Storage.Fnd.Wnd.windows.length-1)
			$entry_o:=Storage.Fnd.Wnd.windows[$i]
			
			If ($isWindow_b)
				If ($entry_o.window=$inNumber_i)
					$entry_o.inMenu:=False
				End if 
			Else 
				If ($entry_o.process=$inNumber_i)
					$entry_o.inMenu:=False
				End if 
			End if 
		End for 
	End if 
	
End use 

Fnd_Menu_MenuBar("*")
