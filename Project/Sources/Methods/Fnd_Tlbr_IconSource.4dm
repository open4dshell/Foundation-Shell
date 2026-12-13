//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_IconSource (sources; pixels) --> Object

// Chooses which of an icon's source pictures to draw a strip from, when the icon comes in
//   several sizes. The smallest source at least as large as the pixels wanted is chosen, so the
//   picture is only ever scaled down; if every source is smaller, the largest is chosen.
// $sources_o has one property for each size, named for its pixels ("16", "24", "256"), holding
//   an object with normal, the platform path of the normal picture, and pressed, the path of the
//   pressed one or an empty text. A size without a normal picture is ignored.
// With $dark_b, and when at least one size also has darkNormal and darkPressed (hand-made dark
//   pictures), only the sizes with a darkNormal are considered, by the same rule, and the choice
//   holds those pictures: normal is darkNormal and pressed is darkPressed, or darkNormal when
//   there is none. With no dark picture at any size, $dark_b changes nothing.

// Access: Private

// Parameters:
//   $sources_o : Object : The source pictures by size
//   $pixels_i : Integer : The size wanted, in pixels
//   $dark_b : Boolean : True to choose among the dark pictures when there are any (optional, default False)

// Returns:
//   $chosen_o : Object : The choice, {size; normal; pressed}, or Null when there is no usable source

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($sources_o : Object; $pixels_i : Integer; $dark_b : Boolean)->$chosen_o : Object

var $key_t; $normal_t; $pressed_t : Text
var $size_i; $above_i; $largest_i : Integer
var $entry_o : Object
var $useDark_b : Boolean

$chosen_o:=Null
$above_i:=0
$largest_i:=0

$useDark_b:=False

If ($sources_o#Null)
	If ($dark_b)
		For each ($key_t; $sources_o)
			$entry_o:=$sources_o[$key_t]
			If (($entry_o#Null) && (Num($key_t)>0))
				If (String($entry_o.darkNormal)#"")
					$useDark_b:=True
				End if 
			End if 
		End for each 
	End if 
	
	For each ($key_t; $sources_o)
		$entry_o:=$sources_o[$key_t]
		$size_i:=Num($key_t)
		
		If (($entry_o#Null) && ($size_i>0))
			If ($useDark_b)
				$normal_t:=String($entry_o.darkNormal)
			Else 
				$normal_t:=String($entry_o.normal)
			End if 
			
			If ($normal_t#"")
				If ($size_i>$largest_i)
					$largest_i:=$size_i
				End if 
				
				If (($size_i>=$pixels_i) && (($above_i=0) || ($size_i<$above_i)))
					$above_i:=$size_i
				End if 
			End if 
		End if 
	End for each 
	
	If ($above_i=0)
		$above_i:=$largest_i
	End if 
	
	If ($above_i>0)
		$entry_o:=$sources_o[String($above_i)]
		If ($useDark_b)
			$normal_t:=String($entry_o.darkNormal)
			$pressed_t:=String($entry_o.darkPressed)
			If ($pressed_t="")
				$pressed_t:=$normal_t
			End if 
		Else 
			$normal_t:=String($entry_o.normal)
			$pressed_t:=String($entry_o.pressed)
		End if 
		$chosen_o:=New object("size"; $above_i; "normal"; $normal_t; "pressed"; $pressed_t)
	End if 
End if 
