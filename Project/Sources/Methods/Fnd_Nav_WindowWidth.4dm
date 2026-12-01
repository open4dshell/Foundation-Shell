//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_WindowWidth --> Number

// Returns the width to use for the navigation palette, and copies the button
//   labels onto Fnd.Nav.label1 … label40, which the palette form displays.

// Access: Private

// Parameters: Nothing

// Returns: 
//   $windowWidth_i : Longint : The width to use

// Created by Dave Batton on Jul 1, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$windowWidth_i : Integer

var $numButtons_i; $buttonNumber_i; $fontSize_i; $fontStyle_i; $neededWidth_i : Integer
var $fontName_t; $buttonLabel_t : Text

Fnd_Nav_Init

$windowWidth_i:=0  // You can set this to a positive number to be the minimum palette window width.

$numButtons_i:=Storage.Fnd.Nav.buttons.length
If ($numButtons_i>Num(Storage.Fnd.Nav.maxButtons))
	$numButtons_i:=Num(Storage.Fnd.Nav.maxButtons)
End if 

// Try to match what we've picked in the style sheet. Fnd_FontDiscovery fills Storage.font
//   from a process of its own, so it may not have run yet (and never does headless).
$fontName_t:=String(Storage.font.smallName)
$fontSize_i:=Num(Storage.font.smallSize)
$fontStyle_i:=Num(Storage.font.smallStyle)

If ($fontSize_i=0)
	$fontSize_i:=12  // A typical small system size until font discovery has run
End if 

$fontSize_i:=$fontSize_i+1

For ($buttonNumber_i; 1; $numButtons_i)
	$buttonLabel_t:=String(Storage.Fnd.Nav.buttons[$buttonNumber_i-1].label)
	$neededWidth_i:=Fnd_Ext_TextWidth($buttonLabel_t; $fontName_t; $fontSize_i; $fontStyle_i)+16  // 16 is the margin.
	If ($neededWidth_i>$windowWidth_i)
		$windowWidth_i:=$neededWidth_i
	End if 
	Fnd.Nav["label"+String($buttonNumber_i)]:=$buttonLabel_t
End for 
