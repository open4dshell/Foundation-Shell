//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_MenuBar

// A (hopefully) temporary method that asks the menu bar component to
//   install the menu bar after a short delay. Must be run from a new process,
//   but this method handles that.
// This is necessary because a menu bar can't be installed at startup with
//   the first version of 4D v11 SQL.

// Access: Private

// Parameters: 
//   $inInternally_i : Longint : Used internally

// Returns: Nothing

// Created by Dave Batton on Oct 24, 2007
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inInternally_i : Integer)

var $processID_i : Integer

If (Count parameters=1)
	While (Process number("$Fnd_Art_StartupDialog")>0)
		DELAY PROCESS(Current process; 10)
	End while 
	
	//Fnd_Menu_MenuBar ("*")  ` Thought this would work. It doesn't.
	POST KEY(Character code("s"); Command key mask; 1)  // Trigger a menu item that calls Fnd_Shell_OnStartup.
	
Else 
	$processID_i:=New process(Current method name; Fnd_Gen_DefaultStackSize; "$Fnd_Shell menu bar installer"; 1)
End if 
