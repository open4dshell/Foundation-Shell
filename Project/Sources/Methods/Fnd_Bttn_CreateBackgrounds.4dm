//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Bttn_CreateBackgrounds


// Because of the time to do the picture maths for the middle bit of the button, we

//   will pre-build different sized middle slices and store them in an array.  


// Access: Private


// Parameters: None


// Returns: Nothing


// Created by Mark Mitchenall on 18/9/01

//   Original Method Name: rollover_CreateBackgrounds

//   Part of the toolbar_Component, ©2001 mitchenall.com

//   Used with permission.

// Modified by Dave Batton on Feb 20, 2004

//   Updated specifically for use by the Foundation Shell.

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


// Modified: [1] John Craig, 02/07/2014, 13:34:23 Changed | picture operator to COMBINE PICTURES with Superimposition method

var $slice_pic; $previous_pic; $shiftedSlice_pic : Picture
var $widthNumber_i : Integer

// Nine slices: element 0 is 1 pixel wide, then 2, 4, 8, 16, 32, 64, 128 and 256.
Fnd.Bttn.bgMiddles:=New collection

// Get the 1-pixel wide middle portion
$previous_pic:=Fnd.Bttn.bgMid
Fnd.Bttn.bgMiddles.push($previous_pic)

// Create middle portions of backgrounds at the various widths in the collection.
For ($widthNumber_i; 1; 8)
	// Create the next slice by shifting the previous size
	//   and superimposing it on the same piece, unshifted.
	$shiftedSlice_pic:=($previous_pic+(0 ?+ ($widthNumber_i-1)))
	COMBINE PICTURES($slice_pic; $previous_pic; Superimposition; $shiftedSlice_pic)
	Fnd.Bttn.bgMiddles.push($slice_pic)
	$previous_pic:=$slice_pic
End for 
