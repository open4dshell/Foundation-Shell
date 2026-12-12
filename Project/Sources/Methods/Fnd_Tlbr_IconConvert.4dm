//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_IconConvert (source; stem; target) --> Integer

// Turns one classic toolbar icon into the modern strips and writes them in the target
//   folder: Round_<stem>, <stem> and 16_<stem>, each with the "", "@2x", "_dark" and
//   "@2x_dark" variants, twelve files. Files already there are replaced.
// <stem>_a.png is the normal picture and is required. <stem>_b.png is the pressed one;
//   without it the normal picture is used. <stem>_c.png is not used.

// Access: Private

// Parameters:
//   $source_d : 4D.Folder : The folder holding the classic pictures
//   $stem_t : Text : The icon's name without _a.png
//   $target_d : 4D.Folder : The folder to write to, created if it is missing

// Returns:
//   $count_i : Integer : The number of files written (0 if <stem>_a.png is missing)

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($source_d : 4D.Folder; $stem_t : Text; $target_d : 4D.Folder)->$count_i : Integer

var $normal_t; $pressed_t; $kind_t; $prefix_t; $suffix_t : Text
var $normal_x; $pressed_x : Blob
var $kinds_c; $variants_c : Collection
var $variant_o : Object
var $strip_pic : Picture
var $file_f : 4D.File

$count_i:=0

If ($source_d#Null)
	If ($source_d.exists)
		$file_f:=$source_d.file($stem_t+"_a.png")
		If ($file_f.exists)
			$normal_x:=$file_f.getContent()
			BASE64 ENCODE($normal_x; $normal_t)
			$normal_t:=Replace string(Replace string($normal_t; Char(13); ""); Char(10); "")
			
			$file_f:=$source_d.file($stem_t+"_b.png")
			If ($file_f.exists)
				$pressed_x:=$file_f.getContent()
				BASE64 ENCODE($pressed_x; $pressed_t)
				$pressed_t:=Replace string(Replace string($pressed_t; Char(13); ""); Char(10); "")
			End if 
			
			If (Not($target_d.exists))
				$target_d.create()
			End if 
			
			$kinds_c:=New collection("Round"; "24"; "16")
			$variants_c:=New collection({suffix: ""; scale: 1; dark: False}; {suffix: "@2x"; scale: 2; dark: False}; {suffix: "_dark"; scale: 1; dark: True}; {suffix: "@2x_dark"; scale: 2; dark: True})
			
			For each ($kind_t; $kinds_c)
				Case of 
					: ($kind_t="Round")
						$prefix_t:="Round_"
					: ($kind_t="16")
						$prefix_t:="16_"
					Else 
						$prefix_t:=""
				End case 
				
				For each ($variant_o; $variants_c)
					$strip_pic:=Fnd_Tlbr_IconStrip($kind_t; $variant_o.scale; $variant_o.dark; $normal_t; $pressed_t)
					If (Picture size($strip_pic)>0)
						$suffix_t:=$variant_o.suffix
						$file_f:=$target_d.file($prefix_t+$stem_t+$suffix_t+".png")
						WRITE PICTURE FILE($file_f.platformPath; $strip_pic; ".png")
						$count_i:=$count_i+1
					End if 
				End for each 
			End for each 
		End if 
	End if 
End if 
