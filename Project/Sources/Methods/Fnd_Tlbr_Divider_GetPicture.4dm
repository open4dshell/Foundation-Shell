//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_Divider_GetPicture (divider picture name) --> Picture

// Returns the toolbar divider picture * 4 so it works as a button object.
// This is the divider version of the Fnd_Bttn_GetPicture method.

// Access: Private

// Parameters: 
//   $pictureName_t : Text : The name of the toolbar divider picture

// Returns: 
//   $divider_pic : Picture : The buttonized toolbar divider picture

// Created by Dave Batton on Feb 15, 2004
// [1] Added by: John Craig (12/10/09) - to use external image library
// WBS 03 December 2024: Swap to var syntax for declarations
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($pictureName_t : Text)->$divider_pic : Picture

Fnd_Bttn_Init  // [1]

If (String(Storage.Fnd.Bttn.picturePath)#"")  // [1]
	READ PICTURE FILE(String(Storage.Fnd.Bttn.picturePath)+$pictureName_t+".png"; $divider_pic)  // [1]
Else 
	GET PICTURE FROM LIBRARY($pictureName_t; $divider_pic)
	
End if 

$divider_pic:=$divider_pic/$divider_pic/$divider_pic/$divider_pic

$divider_pic:=$divider_pic