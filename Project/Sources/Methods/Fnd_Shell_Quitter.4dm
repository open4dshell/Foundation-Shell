//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_Quitter

// This process tries to tell all of the other processes to quit.
// Called as a new process from Fnd_Gen_QuitNow.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 8, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Reworked this method so Fnd_Gen_QuitNow isn't called if we actually
//   get to the part where we set Storage.Fnd.Shell.running to False.
// Modified by Dave Batton on Dec 11, 2004
//   Now calls QUIT 4D if we're using 4D Runtime or 4D Runtime Classic.
// Modified by: Walt Nelson (12/30/10) commented out SET MENU BAR (1;1)
// This command CANNOT be called from a component in v12.1 or less
// Modified by: Walt Nelson (5/14/11) - v12.2 returns the SET MENU BAR to v11 behavior
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart, 2026-12-12 - logs each stage of a quit to Fnd_Shell_ShutdownLog
// ----------------------------------------------------

var $quitIsOK_b : Boolean
var $4D_version_i : Integer

Fnd_Shell_Init

// Make sure we're running.  Otherwise trying to save preferences
//    that haven't been initialized will cause problems.
If (Bool(Storage.Fnd.Shell.running))
	
	Fnd_Shell_ShutdownLog("Quit requested"; True)

	//First, close all windows that have requested a Close message.
	// Pass True to wait for all of the windows to close.
	If (Fnd_Wnd_CloseAllWindows(True))
		Fnd_Shell_ShutdownLog("Windows closed")

		// If they all closed (nobody canceled the attempt) then tell all of the other processes to end.
		If (Fnd_Shell_QuitAllProcesses)
			Fnd_Shell_ShutdownLog("Processes ended")

			Fnd_Pref_SavePrefs  // Save the user's preferences.

			$quitIsOK_b:=True
			If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_Quit")=1)
				EXECUTE METHOD("Fnd_Hook_Shell_Quit"; $quitIsOK_b)
				Fnd_Shell_ShutdownLog("Fnd_Hook_Shell_Quit returned "+Choose($quitIsOK_b; "True"; "False: quit cancelled"))
			End if

			If ($quitIsOK_b)  // See if the developer will allow us to quit.
				Fnd_Log_Shutdown  // Producers have finished; drain excluded log workers.
				Use (Storage.Fnd.Shell)
					Storage.Fnd.Shell.running:=False  // Checked below and by Fnd_Shell_Restart.
				End use
			End if

		Else
			Fnd_Shell_ShutdownLog("Quit cancelled: a process did not end, or the quit was cancelled meanwhile")
		End if

	Else
		Fnd_Shell_ShutdownLog("Quit cancelled: windows still open: "+Fnd_Wnd_Windows(New object("closeable"; True)).extract("title").join(", "))
	End if
End if

Fnd_Gen_QuitNow(False)  // We're done trying to quit.

If (Not(Bool(Storage.Fnd.Shell.running)))
	// Dropped from this test: _o_4D Interpreted desktop. Obsolete, and gone from the
	//   Application type constants, which are now 4D Local mode, 4D Volume desktop,
	//   4D Desktop, 4D Remote mode, 4D Server and tool4d.
	If ((Is compiled mode) | (Macintosh option down) | (Application type=4D Desktop))
		If (String(Storage.Fnd.Shell.shutdownLog)#"")  // Not when the shell never ran
			Fnd_Shell_ShutdownLog("QUIT 4D")
		End if
		QUIT 4D
	Else 
		Fnd_Shell_ShutdownLog("Foundation reset; interpreted, so no QUIT 4D")
		Fnd_Gen_Reset  // So all of our variables will get re-initialized if we startup again.
		
		$4D_version_i:=Num(Application version)
		
		Case of 
			: ($4D_version_i<1200)  // any v11 version
				SET MENU BAR(1; 1)  // Set the Custom Menus process to the first menu, we MUST do this in v11 or we can't quit!?!
			: ($4D_version_i>=1220)  // any v12 version equal or later than v12.2
				SET MENU BAR(1; 1)  // Set the Custom Menus process to the first menu, we MUST do this in v11 or we can't quit!?!
			Else 
				// Modified by: Walt Nelson (1/22/11)
				// don't call this from v12.1 or SET MENU BAR will crash
		End case 
		
	End if 
End if 