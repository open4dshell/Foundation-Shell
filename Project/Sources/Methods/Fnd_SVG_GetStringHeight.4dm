//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_SVG","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_SVG_GetStringHeight (text; font; size {; style}) --> height

// Returns the height of text in pixels for the supplied font settings.
// 4D constants may be used for the style parameter.

// Access: Shared

// Parameters:
//   $inTxt_string : Text : The text to measure
//   $Txt_fontName : Text : The font used to display the text
//   $Lon_fontSize : Integer : The font size
//   $inLon_fonStyle : Integer : The font style (optional)

// Returns:
//   $Lon_height : Real : The text height in pixels

// Created by Vincent de Lachaux on Jul 22, 2008
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTxt_string : Text; $Txt_fontName : Text; $Lon_fontSize : Integer; $inLon_fonStyle : Integer)->$Lon_height : Real

var $Lon_fonStyle; $Lon_Unused : Integer
var $Pic_buffer : Picture
var $Num_width : Real
var $Txt_rootReference; $Txt_string; $Txt_textID : Text


$Txt_string:=$inTxt_string
If (Count parameters>=4)
	$Lon_fonStyle:=$inLon_fonStyle
End if 

$Txt_rootReference:=DOM Create XML Ref("svg"; "http://www.w3.org/2000/svg")

If (OK=1)
	$Txt_textID:=DOM Create XML element($Txt_rootReference; "text")
	DOM SET XML ATTRIBUTE($Txt_textID; "font-family"; $Txt_fontName)
	DOM SET XML ATTRIBUTE($Txt_textID; "font-size"; $Lon_fontSize)
	
	If ($Lon_fonStyle>=8)  //>> line-through
		DOM SET XML ATTRIBUTE($Txt_textID; "text-decoration"; "line-through")
		$Lon_fonStyle:=$Lon_fonStyle-8
	End if 
	
	If ($Lon_fonStyle>=4)  //>> Underline 
		DOM SET XML ATTRIBUTE($Txt_textID; "text-decoration"; "underline")
		$Lon_fonStyle:=$Lon_fonStyle-4
	End if 
	
	If ($Lon_fonStyle>=2)  //>> Italic 
		DOM SET XML ATTRIBUTE($Txt_textID; "font-style"; "italic")
		$Lon_fonStyle:=$Lon_fonStyle-2
	End if 
	
	If ($Lon_fonStyle=1)  //>> Bold 
		DOM SET XML ATTRIBUTE($Txt_textID; "font-weight"; "bold")
	End if 
	
	// >> Invisible characters are not treated properly
	// >> So they were  replaced
	// >> {
	$Txt_string:=Replace string($Txt_string; "  "; "==")
	$Txt_string:=Replace string($Txt_string; "\t"; "====")
	// >> }
	
	DOM SET XML ELEMENT VALUE($Txt_textID; $Txt_string)
	
	SVG EXPORT TO PICTURE($Txt_rootReference; $Pic_buffer)
	PICTURE PROPERTIES($Pic_buffer; $Num_width; $Lon_height; $Lon_Unused; $Lon_Unused; $Lon_Unused)
	$Pic_buffer:=$Pic_buffer*0
	
	
	DOM CLOSE XML($Txt_rootReference)
End if 
