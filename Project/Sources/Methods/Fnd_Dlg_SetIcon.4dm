//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_SetIcon ({icon number})

// Sets the icon for the upcoming alert.
//   0 = Default icon (Note)
//   1 = Note Icon
//   2 = Warn Icon
//   3 = Stop Icon

// These Foundation constants are available:
//   Fnd_Dlg_NoteIcon = Note Icon
//   Fnd_Dlg_WarnIcon = Warn Icon
//   Fnd_Dlg_StopIcon = Stop Icon

// See also Fnd_Dlg_CustomIcon.

// Access: Shared

// Parameters: 
//   $inIconNumber_i : Longint : Icon number (optional)

// Returns: Nothing

// Created by Dave Batton on Jul 4, 2003
// Modified by Dave Batton on May 15, 2005
//   Rewritten to save the Picture Library icon name rather than the number.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inIconNumber_i : Integer)

Fnd_Dlg_Init

Case of 
	: ($inIconNumber_i=Fnd_Dlg_WarnIcon)
		Fnd.Dlg.IconPictureName_t:="Fnd_Dlg_OSX_WarnIcon"
		
	: ($inIconNumber_i=Fnd_Dlg_StopIcon)
		Fnd.Dlg.IconPictureName_t:="Fnd_Dlg_OSX_StopIcon"
		
	Else   // No parameter, the default, the note icon or anything else.
		Fnd.Dlg.IconPictureName_t:="Fnd_Dlg_OSX_NoteIcon"
End case 
