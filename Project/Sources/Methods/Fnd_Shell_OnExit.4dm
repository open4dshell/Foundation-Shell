//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_OnExit

// Called from the shell's On Exit database method.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 17, 2003
// ----------------------------------------------------

var $timeout_i : Integer

If (Application type=4D Server)
	Fnd_List_OnExit  // Save any lists to the data file so we can restore them later.
	
Else 
	Fnd_List_OnExit  // Save any lists to the data file so we can restore them later.
	
	// If we're in this method because we called Fnd_Gen_QuitNow, calling it again,
	//   shouldn't be a problem.  If we quit some other way, this is a good thing to run
	//   to properly close all of the windows and end any processes.
	Fnd_Gen_QuitNow(True)
	
	$timeout_i:=Tickcount+(30*60)  // 30 second timout.
	
	Repeat 
		IDLE
	Until ((Not(Fnd_Gen_QuitNow)) | (Tickcount>$timeout_i))
End if 