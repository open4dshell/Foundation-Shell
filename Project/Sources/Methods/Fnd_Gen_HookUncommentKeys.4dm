//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookUncommentKeys ($keys_c : Collection) --> Collection

// The keys of a hook's lines (Fnd_Gen_HookLines with True) with every leading "//" removed, and
//   the whitespace after each, so a line shows the same key whether or not it is commented out:
//   "// //MARK:- x" gives "MARK:- x", "// $a:=1" gives "$a:=1", "$a:=1" is unchanged. The
//   collection passed is not changed.

// Access: Private

// Parameters:
//   $keys_c : Collection : Normalised line keys, as Text

// Returns:
//   $stripped_c : Collection : The keys without their leading comment marks

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($keys_c : Collection)->$stripped_c : Collection

var $key_t : Text
var $start_i : Integer

$stripped_c:=New collection

For each ($key_t; $keys_c)

	While (Substring($key_t; 1; 2)="//")
		$key_t:=Substring($key_t; 3)
		$start_i:=1

		While (($start_i<=Length($key_t)) && ((Character code($key_t[[$start_i]])=32) || (Character code($key_t[[$start_i]])=9)))
			$start_i:=$start_i+1
		End while

		$key_t:=Substring($key_t; $start_i)
	End while

	$stripped_c.push($key_t)
End for each
