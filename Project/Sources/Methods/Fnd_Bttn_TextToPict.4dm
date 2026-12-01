//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Bttn","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Bttn_TextToPict (text;fontName;fontSize;fontFace;width;height{;color}) --> Picture

// Converts a text string to a picture of the text.

// Access: Private

// Parameters: 
//   $text_t : Text : Text to make into picture

// Returns: 
//   $image_pic : Picture : A picture of the text

// Created by Jean Pierre Ribreau.
//   Original Method Name: JPR_TextToPict on 5/5/01
// Modified by Dave Batton on March 31, 2008
//   Completely rewritten to use SVG. Contains none of the original code.
// Modified by: Walt Nelson (2/11/10) added to parameters to line 48 to render labels correctly with v11.6 MC1
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

//This Picture can be used for Tabs, menus or any other use in 4D
#DECLARE($text_t : Text; $fontName_t : Text; $fontSize_i : Integer; $fontStyle_i : Integer; $width_i : Integer; $height_i : Integer; $inFontColor_i : Integer)->$image_pic : Picture

var $fontWeight_t; $fill_t; $xmlRoot_t; $elementRef_t : Text
var $fontColor_i; $color_t : Integer

If (Count parameters>6)
	$fontColor_i:=$inFontColor_i
Else 
	$fontColor_i:=0x0000  // Default to black.
End if 

Case of 
	: ($fontStyle_i=Bold)
		$fontWeight_t:="bold"
	Else 
		$fontWeight_t:="normal"
End case 

$fill_t:=Fnd_Bttn_ColorToString($fontColor_i)

$xmlRoot_t:=DOM Create XML Ref("svg"; "http://www.w3.org/2000/svg")
$elementRef_t:=DOM Create XML element($xmlRoot_t; "text"; "font-family"; $fontName_t; "font-size"; $fontSize_i; "font-weight"; $fontWeight_t; "fill"; $fill_t; "y"; "1em")  // Modified by: Walt Nelson (2/11/10)
//$elementRef_t:=DOM Create XML element($xmlRoot_t;"text";"font-family";$fontName_t;"font-size";$fontSize_i;"font-weight";$fontWeight_t;"fill";$fill_t)
DOM SET XML ELEMENT VALUE($elementRef_t; $text_t)
SVG EXPORT TO PICTURE($xmlRoot_t; $image_pic; Get XML data source)
DOM CLOSE XML($xmlRoot_t)
