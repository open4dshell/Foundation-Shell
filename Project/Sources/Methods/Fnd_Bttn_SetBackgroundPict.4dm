//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------

// Project Method: Fnd_Bttn_SetBackgroundPict (left, middle, right{; pref left; pref middle; pref right})


// Call this to specify the images to use for the button background.


// Access: Shared


// Parameters: 

//   $left_pic : Picture : The left edge of the button

//   $middle_pic : Picture : The middle of the button (generally 1 pixel wide)

//   $right_pic : Picture : The right edge of the button

//   $selectedLeft_pic : Picture : The left edge of the currently selected button (optional)

//   $selectedMiddle_pic : Picture : The middle of the currently selected button (optional)

//   $inSelectedRight_pic : Picture : The right edge of the currently selected button (optional)


// Returns: Nothing


// Created by Mark Mitchenall on 7/8/02

//   Original Method Name: rollover_SetBackgroundPict

//   Part of the toolbar_Component, ©2001 mitchenall.com

//   Used with permission.

// Modified by Dave Batton on Feb 20, 2004

//   Updated specifically for use by the Foundation Shell.

// Modified by Dave Batton on Apr 13, 2005

//   Added support for setting the "Pref" background images.

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($left_pic : Picture; $middle_pic : Picture; $right_pic : Picture; $selectedLeft_pic : Picture; $selectedMiddle_pic : Picture; $inSelectedRight_pic : Picture)

Fnd.Bttn.bgLeft:=$left_pic
Fnd.Bttn.bgMid:=$middle_pic
Fnd.Bttn.bgRight:=$right_pic

// Create the backgrounds at the various widths used to build

//   images quicker.

Fnd_Bttn_CreateBackgrounds

// If passed, set the Pref background images.

If (Count parameters>=6)
	Fnd.Bttn.bgLeftCrnt:=$selectedLeft_pic
	Fnd.Bttn.bgMidCrnt:=$selectedMiddle_pic
	Fnd.Bttn.bgRightCrnt:=$inSelectedRight_pic
End if 