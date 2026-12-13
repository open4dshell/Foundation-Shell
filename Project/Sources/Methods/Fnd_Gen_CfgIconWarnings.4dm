//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgIconWarnings (icon) --> Text

// Works out what is doubtful about an icon of the icon converter's list, for its Warnings column.
//   One warning so far: a source that would be enlarged by more than 25% to draw a strip. For each
//   glyph the strips use (18 and 36 pixels for Round, 24 and 48, 16 and 32), the source
//   Fnd_Tlbr_IconSource would choose is compared with the glyph, for the normal pictures and, when
//   the icon has dark pictures, for those too. The worst case is reported, as
//   "Enlarged 1.5×; needs a 48 px source". Warnings are joined with "; ".

// Access: Private

// Parameters:
//   $icon_o : Object : An icon of the list (see Fnd_Gen_CfgIconGroup)

// Returns:
//   $warnings_t : Text : The warnings, or an empty text when there are none

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($icon_o : Object)->$warnings_t : Text

var $ratio_t; $key_t : Text
var $glyph_i; $needed_i : Integer
var $hasDark_b; $dark_b : Boolean
var $ratio_r; $worst_r : Real
var $glyphs_c; $found_c : Collection
var $pick_o; $entry_o : Object

$warnings_t:=""
$found_c:=New collection

If (($icon_o#Null) && ($icon_o.sizes#Null))
	// MARK: Enlargement
	$hasDark_b:=False
	For each ($key_t; $icon_o.sizes)
		$entry_o:=$icon_o.sizes[$key_t]
		If ($entry_o#Null)
			If (String($entry_o.darkNormal)#"")
				$hasDark_b:=True
			End if 
		End if 
	End for each 
	
	$glyphs_c:=New collection(18; 36; 24; 48; 16; 32)
	$worst_r:=0
	$needed_i:=0
	
	For each ($glyph_i; $glyphs_c)
		For each ($dark_b; New collection(False; True))
			If (($dark_b=False) | $hasDark_b)
				$pick_o:=Fnd_Tlbr_IconSource($icon_o.sizes; $glyph_i; $dark_b)
				If ($pick_o#Null)
					$ratio_r:=($glyph_i/$pick_o.size)
					If ($ratio_r>$worst_r)
						$worst_r:=$ratio_r
						$needed_i:=$glyph_i
					End if 
				End if 
			End if 
		End for each 
	End for each 
	
	If ($worst_r>1.25)
		$ratio_t:=Replace string(String(Round($worst_r; 1)); ","; ".")
		$found_c.push("Enlarged "+$ratio_t+"×; needs a "+String($needed_i)+" px source")
	End if 
End if 

$warnings_t:=$found_c.join("; ")
