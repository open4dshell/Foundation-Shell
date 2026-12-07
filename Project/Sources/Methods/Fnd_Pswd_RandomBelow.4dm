//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_RandomBelow ($upperBound_i : Integer) --> $value_i : Integer

// Returns a whole number from 0 up to but not including the bound, drawn from
//   Generate UUID rather than Random, and free of modulo bias.

// Access: Private

// Parameters:
//   $upperBound_i : Integer : One past the largest value wanted

// Returns:
//   $value_i : Integer : A number from 0 to $upperBound_i - 1

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($upperBound_i : Integer)->$value_i : Integer

var $uuid_t; $hex_t : Text
var $draw_i; $position_i; $limit_i : Integer

If ($upperBound_i<=1)
	$value_i:=0
	return
End if

Fnd_Pswd_Init

If (Fnd.Pswd=Null)
	Fnd.Pswd:=New object  // Per process, so no Use is needed.
End if

If (Fnd.Pswd.uuid=Null)

	// Built from a string so that no version of 4D ever sees Generate UUID(4)
	//   as source: the parameter arrived in 20 R10 and does not compile before
	//   it. Formula from string compiles once per process, which is also why
	//   this is not Fnd_Shell_CommandWrapper — that rebuilds its table and
	//   recompiles on every call, and this one is called per character.
	If (Bool(Storage.Fnd.Pswd.uuidTakesVersion))
		Fnd.Pswd.uuid:=Formula from string("Generate UUID(4)")

	Else
		Fnd.Pswd.uuid:=Formula from string("Generate UUID")

	End if

End if

// 16^7. Seven hex digits is 28 bits, which stays well inside a 32 bit signed
//   integer and is far more than any alphabet needs.
$limit_i:=268435456

// Discarding the tail that does not divide evenly is what removes the bias.
//   Random%54 favours the first 44 characters of a 54 character alphabet by
//   about a sixth of a percent; this favours nothing. At these bounds a redraw
//   is rarer than one in a million.
$limit_i:=$limit_i-($limit_i%$upperBound_i)

Repeat

	$uuid_t:=Uppercase(String(Fnd.Pswd.uuid.call()))

	// Characters 18 to 32 are random whichever version the UUID is. In a v4
	//   everything but the version and variant nibbles is random; in a v7 this
	//   is rand_b, the 62 bits below the variant. The 48 bit timestamp a v7
	//   opens with never enters the draw, so a host that has switched its UUID
	//   version changes nothing here.
	$hex_t:=Substring($uuid_t; 18; 7)

	$draw_i:=0

	For ($position_i; 1; 7)
		$draw_i:=($draw_i*16)+(Position($hex_t[[$position_i]]; "0123456789ABCDEF"; *)-1)
	End for

Until ($draw_i<$limit_i)

$value_i:=$draw_i%$upperBound_i
