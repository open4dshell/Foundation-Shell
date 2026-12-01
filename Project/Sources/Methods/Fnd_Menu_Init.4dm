//%attributes = {"invisible":true,"folder":"Fnd_Menu","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Menu_Init

// Builds Storage.Fnd.Menu (the menu bar, shared by every process) and Fnd.Menu (the process state) used by the Fnd_Menu routines.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Aug 31, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Updated to version 4.0.2.
//   Removed the line that set Fnd_Menu_MenuName_t. It's no longer
//   needed because of the way the Fnd_Menu_MenuBarName method
//   is structured.
// Modified by Dave Batton on May 22, 2004
//   Updated the version number to 4.0.3.
//   Removed the <>Fnd_Menu_FileMenu_i initialization and replaced it
//   with a <>Fnd_Menu_MenuNumbersLoaded_b initialization.
//   Now initializes Fnd_Menu_LastMenuBarName_t.
//   Now requires the Localization component.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Menu_Info method.
// Modified by Dave Batton on Aug 13, 2005
//   Added a call to the new Fnd_Menu_LoadMenuTitles routine.
// Modified by Dave Batton on Mar 16, 2006
//   Added a semaphore timeout variable.
//   Wrapped the IP initialization code in the semaphore.
// Modified by Dave Batton on Mar 26, 2007
//   Removed the component check for the Foundation Windows component.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Mod by Wayne Stewart, 2023-07-26
//   Moved the test for the semaphore to inside the initialisation routine
//   previously the semaphore was set and unset every time Fnd_XXX_Init is called
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $firstTime_b : Boolean
var $giveUpTime_i : Integer

Fnd_Init  // All Init methods must call this method

If ((Storage.Fnd.Menu=Null) || (Not(Bool(Storage.Fnd.Menu.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Menu=Null)
			// Menu references from Create menu are shared by every process, so the menu bar is built once and kept here.
			Storage.Fnd.Menu:=New shared object("Initialized"; False; "initializing"; False; "menuBar"; ""; "fileMenu"; ""; "editMenu"; ""; "enterMenu"; ""; "selectMenu"; ""; "toolsMenu"; ""; "windowMenu"; "")
		End if 
		Use (Storage.Fnd.Menu)
			$firstTime_b:=Not(Bool(Storage.Fnd.Menu.initializing))  // The first process to arrive does the work; the others wait below.
			Storage.Fnd.Menu.initializing:=True
		End use 
	End use 

	If (Not($firstTime_b))
		$giveUpTime_i:=Tickcount+(30*60)  // 30 seconds, as the old semaphore allowed.
		While ((Not(Bool(Storage.Fnd.Menu.Initialized))) & (Tickcount<$giveUpTime_i))
			DELAY PROCESS(Current process; 5)
		End while 
		If (Not(Bool(Storage.Fnd.Menu.Initialized)))  // It never finished (it may have aborted): do the setup here.
			Fnd_Gen_BugAlert(Current method name; "Another process did not finish initialising Fnd_Menu within 30 seconds; this one is doing it.")
			$firstTime_b:=True
		End if 
	End if 

	If ($firstTime_b)
		Fnd_Menu_Localize  // Must be done before building the menu bar.
		Fnd_Menu_BuildMenuBar  // Fills Storage.Fnd.Menu
		Use (Storage.Fnd.Menu)
			Storage.Fnd.Menu.Initialized:=True  // Last, so a waiting process sees a finished menu bar.
		End use 
	End if 
End if 

If (Fnd.Menu=Null)  // So we only do this once per process.
	Fnd.Menu:=New object(\
		"menuName"; ""; \
		"windowMenuNumber"; 0; \
		"lastMenuBarName"; "")  // See Fnd_Menu_MenuBarName and Fnd_Menu_MenuBar.
End if 
