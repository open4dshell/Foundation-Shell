//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dlg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dlg_CustomIcon (picture library name) --> Text

// Allows the developer to set and get the custom icon name.
// The name may be a picture library name, the name of a PNG (without
//   ".png") in the Fnd_Bttn picture folders, or the full path of a picture
//   file in either system or POSIX form.
// See also Fnd_Dlg_SetIcon.

// Access: Shared

// Parameters:
//   $inPictureLibraryName_t : Text : The picture name or full path

// Returns: 
//   $inPictureLibraryName_t : Text : The current picture name

// Created by Dave Batton on May 15, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPictureLibraryName_t : Text)->$customIconName_t : Text

Fnd_Dlg_Init

If (Count parameters>=1)
	Fnd.Dlg.IconPictureName_t:=$inPictureLibraryName_t
End if 

$customIconName_t:=Fnd.Dlg.IconPictureName_t