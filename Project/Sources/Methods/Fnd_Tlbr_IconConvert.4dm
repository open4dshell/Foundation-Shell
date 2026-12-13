//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_IconConvert (source; stem; target {; sources}) --> Integer

// Turns one classic toolbar icon into the modern strips and writes them in the target
//   folder: Round_<stem>, <stem> and 16_<stem>, each with the "", "@2x", "_dark" and
//   "@2x_dark" variants, twelve files. Files already there are replaced.
// <stem>_a.png is the normal picture and is required. <stem>_b.png is the pressed one;
//   without it the normal picture is used. <stem>_c.png is not used.
// Hand-made dark pictures, <stem>_dark_a.png (or <stem>_dark.png) and <stem>_dark_b.png, are used for
//   the _dark and @2x_dark files when the dark normal picture exists, the dark pressed one falling
//   back to it; the light files never use them. With $sources_o they are the darkNormal and
//   darkPressed of each size (see Fnd_Tlbr_IconSource).
// With $sources_o the pictures come from there instead of the source folder, which is then
//   ignored (pass Null), and the stem is only the name given to the files written. $sources_o
//   has one property for each size in pixels ("16", "24", "256"), holding {normal; pressed}, the
//   platform paths of the pictures (pressed may be empty). Each strip is drawn from the smallest
//   size that is at least as large as its glyph (18 points for Round, 24 or 16 otherwise, doubled
//   for @2x), or from the largest when none is.

// Access: Private

// Parameters:
//   $source_d : 4D.Folder : The folder holding the classic pictures (Null when $sources_o is given)
//   $stem_t : Text : The icon's name without _a.png, which is also the name of the files written
//   $target_d : 4D.Folder : The folder to write to, created if it is missing
//   $sources_o : Object : The pictures by size in pixels (optional, default the source folder)

// Returns:
//   $count_i : Integer : The number of files written (0 if there is no normal picture)

// Created by Wayne Stewart (Claude) on 2026-12-12
// Wayne Stewart (Claude), 2026-12-12 - optional pictures by size, for an icon that comes in several; dark pictures
// ----------------------------------------------------

#DECLARE($source_d : 4D.Folder; $stem_t : Text; $target_d : 4D.Folder; $sources_o : Object)->$count_i : Integer

var $normal_t; $pressed_t; $darkNormal_t; $darkPressed_t; $drawNormal_t; $drawPressed_t; $kind_t; $prefix_t; $suffix_t : Text
var $glyph_i : Integer
var $ready_b : Boolean
var $kinds_c; $variants_c : Collection
var $variant_o; $pick_o : Object
var $strip_pic : Picture
var $file_f : 4D.File

$count_i:=0
$ready_b:=False

If ($sources_o#Null)
	$ready_b:=(Fnd_Tlbr_IconSource($sources_o; 1)#Null)
Else 
	If ($source_d#Null)
		If ($source_d.exists)
			$file_f:=$source_d.file($stem_t+"_a.png")
			If ($file_f.exists)
				$normal_t:=Fnd_Tlbr_IconBase64($file_f.platformPath)
				$pressed_t:=Fnd_Tlbr_IconBase64($source_d.file($stem_t+"_b.png").platformPath)
				$ready_b:=True
				
				$file_f:=$source_d.file($stem_t+"_dark_a.png")
				If (Not($file_f.exists))
					$file_f:=$source_d.file($stem_t+"_dark.png")
				End if 
				If ($file_f.exists)
					$darkNormal_t:=Fnd_Tlbr_IconBase64($file_f.platformPath)
					$darkPressed_t:=Fnd_Tlbr_IconBase64($source_d.file($stem_t+"_dark_b.png").platformPath)
					If ($darkPressed_t="")
						$darkPressed_t:=$darkNormal_t
					End if 
				End if 
			End if 
		End if 
	End if 
End if 

If ($ready_b)
	If (Not($target_d.exists))
		$target_d.create()
	End if 
	
	$kinds_c:=New collection("Round"; "24"; "16")
	$variants_c:=New collection({suffix: ""; scale: 1; dark: False}; {suffix: "@2x"; scale: 2; dark: False}; {suffix: "_dark"; scale: 1; dark: True}; {suffix: "@2x_dark"; scale: 2; dark: True})
	
	For each ($kind_t; $kinds_c)
		Case of 
			: ($kind_t="Round")
				$prefix_t:="Round_"
				$glyph_i:=18
			: ($kind_t="16")
				$prefix_t:="16_"
				$glyph_i:=16
			Else 
				$prefix_t:=""
				$glyph_i:=24
		End case 
		
		For each ($variant_o; $variants_c)
			If ($sources_o#Null)
				$pick_o:=Fnd_Tlbr_IconSource($sources_o; ($glyph_i*$variant_o.scale); $variant_o.dark)
				$drawNormal_t:=Fnd_Tlbr_IconBase64($pick_o.normal)
				$drawPressed_t:=Fnd_Tlbr_IconBase64($pick_o.pressed)
			Else 
				$drawNormal_t:=$normal_t
				$drawPressed_t:=$pressed_t
				If ($variant_o.dark & ($darkNormal_t#""))
					$drawNormal_t:=$darkNormal_t
					$drawPressed_t:=$darkPressed_t
				End if 
			End if 
			
			$strip_pic:=Fnd_Tlbr_IconStrip($kind_t; $variant_o.scale; $variant_o.dark; $drawNormal_t; $drawPressed_t)
			If (Picture size($strip_pic)>0)
				$suffix_t:=$variant_o.suffix
				$file_f:=$target_d.file($prefix_t+$stem_t+$suffix_t+".png")
				WRITE PICTURE FILE($file_f.platformPath; $strip_pic; ".png")
				$count_i:=$count_i+1
			End if 
		End for each 
	End for each 
End if 
