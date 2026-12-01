//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_OnStartup

// The startup routine for the Foundation Shell.  Called from the On Startup database method.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 16, 2003
// Modified by Dave Batton on Jan 24, 2004
//   Added a call to the new virtual structure hook.
// Modified by Dave Batton on Aug 2, 2004
//   Added the missing call to Fnd_List_OnStartup.
// Modified by Walt Nelson on Sep 30, 2009
//   Added calls to Fnd_Gen_RequiredHostMethod.
// Modified by: Walt Nelson (3/1/10) added Fnd_Host_Tlbr_ButtonClck
// Modified by Doug Hall on 2/7/2023 to call Fnd_Tbl_CreateAccessArray and Fnd_Reltd_Init
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

If ((Macintosh option down) & (Macintosh command down))
	// In case we get in trouble, this might help us get out of it.
	TRACE
End if 

Fnd_Shell_Init

Fnd_Gen_Init  // Makes the Fnd_Hook_ and Fnd_Host_ methods, with the developer's agreement, before anything below calls one

Fnd_Gen_GeneratedReport  // One alert for anything the hook, host and compiler methods needed, and opens them



If (Application type=4D Server)
	If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_InitPlugIns")=1)
		EXECUTE METHOD("Fnd_Hook_Shell_InitPlugIns"; *)
	End if 
	
	Fnd_List_OnStartup
	
Else 
	If (Bool(Storage.Fnd.Shell.running))
		Fnd_Menu_MenuBar("*")  // Just activate the Foundation menu bar.
		
	Else 
		Use (Storage.Fnd.Shell)
			Storage.Fnd.Shell.running:=True  // This will remain True until we quit.  Important to know during development.
		End use 
		
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_Setup")=1)
			EXECUTE METHOD("Fnd_Hook_Shell_Setup"; *)  // Get the developers personalization for this database.
		End if 
		
		Fnd_Art_StartupDialog
		
		Fnd_List_OnStartup  // DB040802 - Update the user's lists if necessary.
		
		// Fnd_IO_Init  ` Pre-load the toolbar images so we don't have to wait for them later. ###
		
		HIDE TOOL BAR  // This shell was not designed to support 4D's toolbar.
		SET WINDOW TITLE(Fnd_Gen_GetDatabaseInfo("DatabaseName"))  // Set the splash screen window title.
		SET ABOUT(Fnd_Loc_GetString("Fnd_Shell"; "AboutMenu")+" "+Fnd_Gen_GetDatabaseInfo("DatabaseName"); "Fnd_Menu_About")  // Install the custom About Box.
		
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_InitPlugIns")=1)
			EXECUTE METHOD("Fnd_Hook_Shell_InitPlugIns"; *)  // The developer hook to initialize the plug-ins.
		End if 
		
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_VirtualStructure")=1)
			EXECUTE METHOD("Fnd_Hook_Shell_VirtualStructure"; *)  // Let the developer set up the virtual structure.
		End if 
		
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Shell_Startup")=1)
			EXECUTE METHOD("Fnd_Hook_Shell_Startup"; *)  // Run the developer's startup code.
		End if 
		
		If (Fnd_Pref_GetBoolean("Fnd_Nav: Open at Startup"; True))
			Fnd_Shell_NavigationPalette  // This calls the hook.  Fnd_Nav_Display doesn't.
		End if 
		
		// ---- JDH 20230207 To initialize Find Related, and dependent access array.
		Fnd_Tbl_Init
		Fnd_Reltd_Init
		// ----
		
		Fnd_Art_StartupDialogClose
		
		Fnd_Shell_MenuBar  // Fnd_Menu_MenuBar doesn't display the menu bar as expected at startup. 
		
		Fnd_Gen_UpdateNotice  // Last: after any installer dialog start-up opened, once per session, never in a compiled host
	End if 
End if 

