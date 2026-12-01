//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_ColorToString (rgb color) --> Text

// Converts a 4D RGB color value to a CSS2-compatible string in the format "#rrggbb".

// Access: Private

// Parameters: 
//   $color_i : Longint : The 4D RGB color

// Returns: 
//   $color_t : Text : The color string

// Created by Dave Batton.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($color_i : Integer)->$color_t : Text

$color_t:=String($color_i; "&x")
$color_t:=Substring($color_t; 3)
Case of 
	: (Length($color_t)=4)
		$color_t:="00"+$color_t
	: (Length($color_t)=8)
		$color_t:=Substring($color_t; 3)
End case 
$color_t:="#"+$color_t
