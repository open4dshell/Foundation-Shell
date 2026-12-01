//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_StartupDialog

// Displays the startup window in a new process.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 2, 2003
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected return parameter definition in header
// Modified by Walt Nelson (2/19/10) fixed when component is compiled and host is intrepreted
// ----------------------------------------------------

var $nil_ptr : Pointer
var $width_i; $height_i; $windowRef_i : Integer
var $formula_t; $FormName_t : Text


Fnd_Art_Init

$FormName_t:=Fnd_Art_SetStartupDialogForm

If ($FormName_t#"")
	
	If (Fnd_Gen_LaunchAsNewProcess("Fnd_Art_StartupDialog"; Storage.Fnd.Art.StartupProcessName))
		BRING TO FRONT(Current process)
		Fnd_Gen_MenuBar  // Install the menu bar for the current process
		Fnd_Wnd_Type(Modal form dialog box)
		
		
		If ($FormName_t="Fnd_Art_StartupDialog")  // There's no custom startup form, open the generic one.
			FORM GET PROPERTIES($FormName_t; $width_i; $height_i)
			$windowRef_i:=Fnd_Wnd_OpenWindow($width_i; $height_i)
			Use (Storage.Fnd.Art)  //  Store the Window reference
				Storage.Fnd.Art.WindowReference:=$windowRef_i
			End use 
			
			DIALOG($FormName_t)
			
		Else   // There's a custom startup form.
			$windowRef_i:=Fnd_Wnd_OpenFormWindow($nil_ptr; $FormName_t)
			
			Use (Storage.Fnd.Art)  //  Store the Window reference
				Storage.Fnd.Art.WindowReference:=$windowRef_i
			End use 
			
			$formula_t:="Dialog:C40(\""+$FormName_t+"\")"  // 40 = DIALOG
			EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
			
		End if 
		
		
		
		CLOSE WINDOW
		
	Else 
		
		
		
		// Wait for the new process to start before returning control to the calling method.
		Repeat 
			DELAY PROCESS(Current process; 5)
		Until (Storage.Fnd.Art.WindowReference#-1)
		
	End if 
End if 