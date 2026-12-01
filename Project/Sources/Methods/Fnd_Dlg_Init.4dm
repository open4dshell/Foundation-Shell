//%attributes = {"invisible":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_Init

// Initializes the settings used by the Fnd_Dlg routines: the shared Storage.Fnd.Dlg
//   (fonts and the message dialog) and the per-process Fnd.Dlg (the next alert).

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Jul 10, 2003
// Modified by Dave Batton on Feb 5, 2004
//   Updated the version to 4.0.2 (skipped 4.0.1).
// Modified by Dave Batton on May 22, 2004
//   Updated the version number to 4.0.3.
//   The localization component is no longer required.
// Modified by Dave Batton on May 30, 2004
//   Updated the version number to 4.0.3.
// Modified by Dave Batton on Dec 26, 2004
//   Updated the version number to 4.0.5 (skipped 4.0.4).
//   Changed the font style for Mac OS X dialogs from bold to plain.
//   Moved the version number to the new Fnd_Dlg_Info method.
// Modified by Dave Batton on May 12, 2005
//   Fixed some font information that didn't match the style sheets being used.
//   Removed the Fnd_Dlg_IconNumber_i variable and replaced it with the new Fnd_Dlg_IconPictureName_t variable.
// Modified by Wayne Stewart, 2018-04-16 - Remove Fnd_Gen_ComponentCheck
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

Fnd_Init  // All Init methods must call this method

C_LONGINT(OK; $ok_i)
var $initialized_b : Boolean
var $empty_pic : Picture

// We want to take care to make sure we don't change the value of the OK variable.
$ok_i:=OK

If ((Storage.Fnd.Dlg=Null) || (Not(Bool(Storage.Fnd.Dlg.Initialized))))
	
	Use (Storage.Fnd)
		
		// Re-tested inside the lock,
		// this is just in case by same freak accident of timing,
		// the same code tries to initialise twice
		If ((Storage.Fnd.Dlg=Null) || (Not(Bool(Storage.Fnd.Dlg.Initialized))))
			
			Storage.Fnd.Dlg:=New shared object
			
			Use (Storage.Fnd.Dlg)
				
				// Define the fonts we'll be using in the alert dialogs.
				Storage.Fnd.Dlg.FontName_t:=Storage.font.largeName
				Storage.Fnd.Dlg.FontSize_i:=Storage.font.largeSize
				Storage.Fnd.Dlg.FontStyle_i:=Storage.font.largeStyle
				Storage.Fnd.Dlg.FontHeight_i:=Storage.font.largeHeight
				
				Storage.Fnd.Dlg.MessageFontName_t:=Storage.font.smallName
				Storage.Fnd.Dlg.MessageFontSize_i:=Storage.font.smallSize
				Storage.Fnd.Dlg.MessageFontStyle_i:=Storage.font.smallStyle
				Storage.Fnd.Dlg.MessageFontHeight_i:=Storage.font.smallHeight
				
				Storage.Fnd.Dlg.SmallFontName_t:=Storage.font.smallName
				Storage.Fnd.Dlg.SmallFontSize_i:=Storage.font.smallSize
				Storage.Fnd.Dlg.SmallFontStyle_i:=Storage.font.smallStyle
				Storage.Fnd.Dlg.SmallFontHeight_i:=Storage.font.smallHeight
				
				// These are shared, since we can have only one message dialog for all processes.
				Storage.Fnd.Dlg.MenuBarName_t:=""  // To implement later?
				Storage.Fnd.Dlg.MessageProcessName_t:="$Progress process"
				Storage.Fnd.Dlg.WindowTitle_t:=""
				Storage.Fnd.Dlg.MessageText_t:=""
				Storage.Fnd.Dlg.ProgFrom_i:=0
				Storage.Fnd.Dlg.ProgTo_i:=0
				Storage.Fnd.Dlg.ProgPercent_r:=0
				Storage.Fnd.Dlg.CancelButton_t:="*"  // Default to "Stop".
				Storage.Fnd.Dlg.CanBeCancelled_b:=False  // Can't cancel unless the developer makes an effort.
				Storage.Fnd.Dlg.ProgAborted_b:=False
				Storage.Fnd.Dlg.MessageClose_b:=False
				
				Storage.Fnd.Dlg.ClickToCopy_b:=False  // See Fnd_Dlg_SetClickToCopy.
				
				Storage.Fnd.Dlg.Initialized:=True
				
			End use 
			
			$initialized_b:=True
			
		End if 
	End use 
	
	If ($initialized_b)  // The localized strings are stored once for everyone.
		Fnd_Dlg_Localize
	End if 
	
End if 

If (Fnd.Dlg=Null)  // So we only do this once per alert.
	
	// Set the default values that the developer will be able to override.
	Fnd.Dlg:=New object
	Fnd.Dlg.Text1_t:=""  // See Fnd_Dlg_SetText.
	Fnd.Dlg.Text2_t:=""
	Fnd.Dlg.Button1_t:=""  // Default
	Fnd.Dlg.Button2_t:=""
	Fnd.Dlg.Button3_t:=""
	Fnd.Dlg.IconPictureName_t:="Fnd_Dlg_OSX_NoteIcon"  // DB050512
	Fnd.Dlg.IconPicture:=$empty_pic
	Fnd.Dlg.RequestDefault_t:=""  // No request enterable area.
	Fnd.Dlg.CanBeCancelled_b:=False
	Fnd.Dlg.buttonClicked_i:=0
	
	Fnd_Dlg_SetProgress(0; 0)
	
	// Fnd.Dlg.RequestValue_t - Don't set this!  If you do, Fnd_Dlg_GetRequest won't work.
End if 

OK:=$ok_i
