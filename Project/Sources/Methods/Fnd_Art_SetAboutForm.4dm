//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Art","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Art_SetAboutForm {(form name)} -> form name

// Allows the developer to specify the form to display when About is selected.

// Access: Shared

// Parameters: 
//   $inFormName_t : Text : The name of the form (optional)

// Returns:
//   $aboutFormName_t : Text : The name of the form

// Created by Dave Batton on Dec 15, 2003
// Modified by Dave Batton on Sep 15, 2007
//   Updated for 4D v11 SQL.
// Modified by Gary Boudreaux on Dec 21, 2008
//   Corrected parameter list in first line of header
// Mod by Wayne Stewart, (2019-10-26) - Fnd-6
// Also now returns name
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inFormName_t : Text)->$aboutFormName_t : Text

Fnd_Art_Init

If (Count parameters=1)
	Use (Storage.Fnd.Art)
		Storage.Fnd.Art.AboutFormName:=$inFormName_t
	End use 
End if 

$aboutFormName_t:=Storage.Fnd.Art.AboutFormName