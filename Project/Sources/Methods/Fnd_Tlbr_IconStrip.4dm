//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_IconStrip (kind; scale; dark; normal; pressed) --> Picture

// Draws one modern toolbar strip from a classic picture and answers it as a PNG picture.
// The strip has four frames stacked top to bottom: normal, clicked, rollover, disabled.
//   "Round" draws each frame on a disc, 32 points square, with the glyph at 18 points.
//   "24" and "16" draw the glyph over the whole cell, with a rounded backing behind the
//   clicked and rollover frames.
// The clicked frame uses the pressed picture, or the normal one if there is none.

// Access: Private

// Parameters:
//   $kind_t : Text : "Round", "24" or "16"
//   $scale_i : Integer : 1 or 2
//   $dark_b : Boolean : True for the dark mode colours
//   $normal_t : Text : The normal PNG, as base64 text
//   $pressed_t : Text : The pressed PNG, as base64 text (optional, empty uses the normal one)

// Returns:
//   $strip_pic : Picture : The strip, as PNG

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($kind_t : Text; $scale_i : Integer; $dark_b : Boolean; $normal_t : Text; $pressed_t : Text)->$strip_pic : Picture

var $svg_t; $ref_t; $glyph_t; $stroke_t; $strokeOpacity_t; $data_t : Text
var $cell_i; $size_i; $glyphSize_i; $top_i; $at_i; $i : Integer
var $frames_c; $backing_c : Collection
var $frame_o; $back_o : Object
var $pic : Picture

If ($pressed_t="")
	$pressed_t:=$normal_t
End if 

If ($kind_t="Round")
	$cell_i:=32*$scale_i
Else 
	$cell_i:=Num($kind_t)*$scale_i
End if 
$size_i:=$cell_i*4

// Single quotes are used while building, and changed to double quotes at the end
$svg_t:="<svg xmlns='http://www.w3.org/2000/svg' xmlns:xlink='http://www.w3.org/1999/xlink' width='"+String($cell_i)+"' height='"+String($size_i)+"' viewBox='0 0 "+String($cell_i)+" "+String($size_i)+"'>"

If ($kind_t="Round")
	$glyphSize_i:=18*$scale_i
	$at_i:=($cell_i-$glyphSize_i)\2
	If ($dark_b)
		$stroke_t:="#FFFFFF"
		$strokeOpacity_t:="0.22"
		$frames_c:=New collection({fill: "#FFFFFF"; opacity: "0.11"}; {fill: "#FFFFFF"; opacity: "0.28"}; {fill: "#FFFFFF"; opacity: "0.2"}; {fill: "#FFFFFF"; opacity: "0.055"})
	Else 
		$stroke_t:="#000000"
		$strokeOpacity_t:="0.18"
		$frames_c:=New collection({fill: "#FFFFFF"; opacity: "0.78"}; {fill: "#000000"; opacity: "0.17"}; {fill: "#000000"; opacity: "0.08"}; {fill: "#FFFFFF"; opacity: "0.43"})
	End if 
Else 
	$glyphSize_i:=$cell_i
	$at_i:=0
	If ($dark_b)
		$backing_c:=New collection(Null; {fill: "#FFFFFF"; opacity: "0.235"}; {fill: "#FFFFFF"; opacity: "0.125"}; Null)
	Else 
		$backing_c:=New collection(Null; {fill: "#000000"; opacity: "0.17"}; {fill: "#000000"; opacity: "0.086"}; Null)
	End if 
End if 

For ($i; 0; 3)
	$top_i:=$cell_i*$i
	
	If ($kind_t="Round")
		$frame_o:=$frames_c[$i]
		$svg_t:=$svg_t+"<circle cx='"+String($cell_i\2)+"' cy='"+String($top_i+($cell_i\2))+"' r='"+String(($cell_i\2)-1)+"' fill='"+String($frame_o.fill)+"' fill-opacity='"+String($frame_o.opacity)+"' stroke='"+$stroke_t+"' stroke-opacity='"+$strokeOpacity_t+"' stroke-width='1'/>"
	Else 
		$back_o:=$backing_c[$i]
		If ($back_o#Null)
			$svg_t:=$svg_t+"<rect x='0' y='"+String($top_i)+"' width='"+String($cell_i)+"' height='"+String($cell_i)+"' rx='"+String(4*$scale_i)+"' ry='"+String(4*$scale_i)+"' fill='"+String($back_o.fill)+"' fill-opacity='"+String($back_o.opacity)+"'/>"
		End if 
	End if 
	
	If ($i=1)
		$data_t:=$pressed_t
	Else 
		$data_t:=$normal_t
	End if 
	$glyph_t:="<image x='"+String($at_i)+"' y='"+String($top_i+$at_i)+"' width='"+String($glyphSize_i)+"' height='"+String($glyphSize_i)+"'"
	If ($i=3)
		$glyph_t:=$glyph_t+" opacity='0.3'"
	End if 
	$svg_t:=$svg_t+$glyph_t+" xlink:href='data:image/png;base64,"+$data_t+"'/>"
End for 

$svg_t:=$svg_t+"</svg>"
$svg_t:=Replace string($svg_t; "'"; "\"")

$ref_t:=DOM Parse XML variable($svg_t)
If (OK=1)
	SVG EXPORT TO PICTURE($ref_t; $pic; Copy XML data source)
	DOM CLOSE XML($ref_t)
	CONVERT PICTURE($pic; ".png")
	$strip_pic:=$pic
End if 
