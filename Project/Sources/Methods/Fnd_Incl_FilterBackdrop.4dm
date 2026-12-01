//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterBackdrop ($width_i : Integer; $height_i : Integer; $dark_b : Boolean) --> $backdrop_pic : Picture

// Returns the filter panel's backdrop at exactly the size given: a rounded panel with a
//   shadow below it, so it reads as raised over the list, in the light or the dark scheme.

// Access: Private

// Parameters:
//   $width_i : Integer : Width in pixels
//   $height_i : Integer : Height in pixels
//   $dark_b : Boolean : True for the dark scheme

// Returns:
//   $backdrop_pic : Picture : The backdrop

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($width_i : Integer; $height_i : Integer; $dark_b : Boolean)->$backdrop_pic : Picture

var $svg_t; $fill_t; $stroke_t; $light_t : Text
var $svg_x : Blob

If ($dark_b)
	$fill_t:="#3A3A3C"
	$stroke_t:="#6A6A6E"
	$light_t:="0.10"
Else
	$fill_t:="#F4F4F4"
	$stroke_t:="#9A9A9A"
	$light_t:="0.85"
End if

$svg_t:="<svg xmlns=\"http://www.w3.org/2000/svg\" width=\""+String($width_i)+"\" height=\""+String($height_i)+"\">"
// The shadow, one pixel right and two down
$svg_t:=$svg_t+"<rect x=\"1.5\" y=\"2.5\" width=\""+String($width_i-2)+"\" height=\""+String($height_i-3)+"\" rx=\"4\" fill=\"#000000\" fill-opacity=\"0.28\"/>"
$svg_t:=$svg_t+"<rect x=\"0.5\" y=\"0.5\" width=\""+String($width_i-2)+"\" height=\""+String($height_i-3)+"\" rx=\"4\" fill=\""+$fill_t+"\" stroke=\""+$stroke_t+"\"/>"
// A light top edge
$svg_t:=$svg_t+"<line x1=\"4\" y1=\"1.5\" x2=\""+String($width_i-5)+"\" y2=\"1.5\" stroke=\"#FFFFFF\" stroke-opacity=\""+$light_t+"\"/>"
$svg_t:=$svg_t+"</svg>"

TEXT TO BLOB($svg_t; $svg_x; UTF8 text without length)
BLOB TO PICTURE($svg_x; $backdrop_pic; ".svg")
