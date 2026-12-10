//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Init

//Must be called at the start of a new process which contains dialogs which have 
//toolbars.  

// Based on Mark Mitchenall's Toolbar Component.
// ©2002 mitchenall.com
// Used with permission.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Mark Mitchenall on July 2, 2002
// Modified by Dave Batton on May 15, 2004
//   This method now initializes the Fnd_Tlbr_PlatformName_t variable.
//   Updated the version number to 4.0.3.
// Modified by Dave Batton on Dec 27, 2004
//   Moved the version number to the new Fnd_Tlbr_Info method.
// Modified by Dave Batton on Jan 9, 2005
//   Changed the default toolbar style name to "Default".
//   Moved the initialization of the Fnd_Tlbr_PlatformName_t variable to the Fnd_Tlbr_StyleName method.
// Modified by Dave Batton on May 10, 2005
//   Changed the Fnd_Tlbr_ObjectStates_at array to a Boolean array named Fnd_Tlbr_ObjectEnabled_ab.
// Modified by Dave Batton on Nov 18, 2005
//   Added support for menu buttons.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-09 - Holds the settings of Fnd_Tlbr_Appearance
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

var $firstTime_b : Boolean
var $i : Integer
var $emptyPicture_pic : Picture

If ((Storage.Fnd.Tlbr=Null) || (Not(Bool(Storage.Fnd.Tlbr.Initialized))))  // So we only do this once per session.
	Use (Storage.Fnd)
		If (Storage.Fnd.Tlbr=Null)
			Storage.Fnd.Tlbr:=New shared object("maxObjects"; 20; "background"; "Auto"; "buttons"; "Plain"; "colour"; "Single"; "icons"; "Lucide")  // maxObjects should match the available form objects.
		End if 
		Use (Storage.Fnd.Tlbr)
			$firstTime_b:=Not(Bool(Storage.Fnd.Tlbr.Initialized))  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Tlbr.Initialized:=True
		End use 
	End use 
End if 

If (Fnd.Tlbr=Null)  // So we only do this once per process.
	Compiler_Fnd_Tlbr2
	
	Fnd.Tlbr:=New object  // Created before calling Fnd_Tlbr_Platform, which calls this method again.
	
	// Initialize the configuration collections: one element per form object, 0-based, so object number n is element n-1.
	Fnd.Tlbr.Names_c:=New collection
	Fnd.Tlbr.Labels_c:=New collection
	Fnd.Tlbr.IconNames_c:=New collection
	Fnd.Tlbr.IconSets_c:=New collection  // Each button's own icon set; empty for the one in Fnd_Tlbr_Appearance
	Fnd.Tlbr.Types_c:=New collection
	Fnd.Tlbr.Enabled_c:=New collection
	Fnd.Tlbr.Methods_c:=New collection
	Fnd.Tlbr.Shortcuts_c:=New collection
	Fnd.Tlbr.ButtonImages_c:=New collection
	Fnd.Tlbr.MenuItems_c:=New collection  // A collection of collections
	For ($i; 1; Storage.Fnd.Tlbr.maxObjects)
		Fnd.Tlbr.Names_c.push("")
		Fnd.Tlbr.Labels_c.push("")
		Fnd.Tlbr.IconNames_c.push("")
		Fnd.Tlbr.IconSets_c.push("")
		Fnd.Tlbr.Types_c.push(0)
		Fnd.Tlbr.Enabled_c.push(False)
		Fnd.Tlbr.Methods_c.push("")
		Fnd.Tlbr.Shortcuts_c.push("")
		Fnd.Tlbr.ButtonImages_c.push($emptyPicture_pic)
		Fnd.Tlbr.MenuItems_c.push(New collection)
	End for 
	
	Fnd.Tlbr.HostPictureVars_c:=New collection  // Pointers, filled by Fnd_Tlbr_SetHostVars. A nil pointer is held as Null.
	Fnd.Tlbr.Status_t:=""  // The status line text; the host form object Fnd_Tlbr_StatusText shows it.
	
	Fnd.Tlbr.Style_t:="Large"
	Fnd.Tlbr.Platform_t:=""
	Fnd.Tlbr.DividerImageName_t:=""
	Fnd.Tlbr.UsedObjects_i:=0  // Keep track of how many objects we've used.
	Fnd.Tlbr.CurrentButton_t:=""  // Keep track of the "current" button's name (Mac OS X Prefs style).
	Fnd.Tlbr.ButtonLeftOffset_i:=0
	Fnd.Tlbr.ButtonTopOffset_i:=0
	Fnd.Tlbr.MenuTopOffset_i:=0
	Fnd.Tlbr.ButtonPadding_i:=0
	Fnd.Tlbr.DividerPadding_i:=0
	Fnd.Tlbr.DividerTopOffset_i:=0
	Fnd.Tlbr.Result_i:=0
	Fnd.Tlbr.ButtonsAreValid_b:=False
	Fnd.Tlbr.BackgroundIsValid_b:=False
	
	Fnd_Tlbr_Platform("Auto")  // Set Fnd.Tlbr.Platform_t and initialize the variables for the default style.
End if 
