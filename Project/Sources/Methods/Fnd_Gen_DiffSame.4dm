//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_DiffSame ($a_c : Collection; $b_c : Collection) --> $same_b : Boolean

// True when the two collections of text have the same elements in the same order, compared by
//   character codes (so case, wildcards and control characters count).

// Access: Private

// Parameters:
//   $a_c : Collection : First collection of text
//   $b_c : Collection : Second collection of text

// Returns:
//   $same_b : Boolean : True if identical

// Created by Wayne Stewart (Claude) on 2026-11-23
// ----------------------------------------------------

#DECLARE($a_c : Collection; $b_c : Collection) -> $same_b : Boolean

var $i : Integer

$same_b:=($a_c.length=$b_c.length)
$i:=0
While ($same_b && ($i<$a_c.length))
	$same_b:=(Compare strings(String($a_c[$i]); String($b_c[$i]); sk char codes)=0)
	$i+=1
End while
