//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Nav","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Nav_WindowHeight --> Number

// Returns the height to use for the navigation palette.

// Access: Private

// Parameters: Nothing

// Returns: 
//   $windowHeight_i : Longint : The height to use

// Created by Dave Batton on Jul 1, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$windowHeight_i : Integer

var $buttonHeight_i; $numButtons_i : Integer

Fnd_Nav_Init

$buttonHeight_i:=20

$numButtons_i:=Storage.Fnd.Nav.buttons.length

If ($numButtons_i<=Num(Storage.Fnd.Nav.maxButtons))
	$windowHeight_i:=($numButtons_i*$buttonHeight_i)
Else 
	$windowHeight_i:=(Num(Storage.Fnd.Nav.maxButtons)*$buttonHeight_i)
End if 
