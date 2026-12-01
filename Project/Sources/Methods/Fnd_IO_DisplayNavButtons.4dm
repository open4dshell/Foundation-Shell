//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_DisplayNavButtons ({enable?}) --> Boolean

// Allows the developer to display or hide the record navigation buttons
//   for the current process.

// Access: Shared

// Parameters: 
//   $inEnable_b : Boolean : True to enable the display of record navigation buttons (optional)

// Returns: 
//   $navButtonsShown_b : Boolean : True if display of record navigation buttons is enabled

// Created by Dave Batton on Jan 6, 2005
// Modified by Gary Boudreaux on Dec 21, 2008
//   Enhanced parameter descriptions in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inEnable_b : Boolean)->$navButtonsShown_b : Boolean

Fnd_IO_Init

If (Count parameters>=1)
	Fnd.IO.DisplayNavButtons_b:=$inEnable_b
End if 

$navButtonsShown_b:=Fnd.IO.DisplayNavButtons_b
