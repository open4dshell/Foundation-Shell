//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_IconStem (name) --> Text

// Returns the bare, lower-case name of a toolbar icon: "Fnd_Bttn_24_Fess@2x_dark",
//   "Fnd_Bttn_Fess" and "Fess" all give "fess".

// Access: Private

// Parameters:
//   $name_t : Text : An icon name or a picture file's name, without its extension

// Returns:
//   $stem_t : Text : The bare name, in lower case

// Created by Wayne Stewart (Claude) on 2026-12-11
// ----------------------------------------------------

#DECLARE($name_t : Text)->$stem_t : Text

var $at_i : Integer

$stem_t:=Lowercase($name_t)

If ($stem_t="fnd_bttn_@")
	$stem_t:=Substring($stem_t; Length("fnd_bttn_")+1)
End if 

Case of 
	: (($stem_t="16_@") | ($stem_t="24_@") | ($stem_t="32_@"))
		$stem_t:=Substring($stem_t; 4)
	: ($stem_t="round_@")
		$stem_t:=Substring($stem_t; Length("round_")+1)
End case 

$at_i:=Position("@2x"; $stem_t)  // Position does not treat @ as a wildcard
If ($at_i>0)
	$stem_t:=Substring($stem_t; 1; $at_i-1)
End if 

If (Length($stem_t)>5)
	If (Position("_dark"; $stem_t; Length($stem_t)-4)>0)
		$stem_t:=Substring($stem_t; 1; Length($stem_t)-5)
	End if 
End if 
