//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_CfgPrefCategory ($name_t : Text; $value_v : Variant {; $type_i : Integer}) --> Text

// Says which group of Foundation's preferences a stored preference belongs to, for the
//   Configurator's reset: "toolbar" for Fnd_Tlbr: Appearance (any name beginning Fnd_Tlbr),
//   "layout" for the list layouts and columns (names beginning Fnd_Out_, Fnd_Out: or Fnd_Incl),
//   "window" for a window position, and an empty text for anything else, which includes
//   every preference the host keeps. A window position is stored under the bare name of its
//   process, so it is recognised by its value: four whole numbers separated by commas, as
//   Fnd_Pref_SetWindow writes them. When the type is passed, it must be Is Window Coordinates
//   too. Names are compared without regard to case.

// Access: Private

// Parameters:
//   $name_t  : Text    : The preference's name
//   $value_v : Variant : The stored value
//   $type_i  : Integer : The stored type (optional; when passed, a window position must have type Is Window Coordinates)

// Returns:
//   $category_t : Text : "window", "layout", "toolbar" or an empty text

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($name_t : Text; $value_v : Variant; $type_i : Integer)->$category_t : Text

var $lower_t : Text
var $part_t : Text
var $parts_c : Collection
var $window_b : Boolean

$lower_t:=Lowercase($name_t)
$category_t:=""

// A window position: four whole numbers, "left, top, right, bottom"
$window_b:=False

If ((Value type($value_v)=Is text) && ((Count parameters<3) || ($type_i=Is Window Coordinates)))
	$parts_c:=Split string(String($value_v); ", ")
	$window_b:=($parts_c.length=4)

	For each ($part_t; $parts_c)
		If ($window_b)
			$window_b:=(($part_t#"") && (Compare strings(String(Num($part_t)); $part_t; sk char codes)=0))  // Not =, which would take an @ in the text as a wildcard
		End if
	End for each
End if

Case of
	: ($window_b)
		$category_t:="window"

	: (Substring($lower_t; 1; Length("fnd_tlbr"))="fnd_tlbr")
		$category_t:="toolbar"

	: ((Substring($lower_t; 1; Length("fnd_out_"))="fnd_out_") || (Substring($lower_t; 1; Length("fnd_out:"))="fnd_out:") || (Substring($lower_t; 1; Length("fnd_incl "))="fnd_incl "))
		$category_t:="layout"
End case
