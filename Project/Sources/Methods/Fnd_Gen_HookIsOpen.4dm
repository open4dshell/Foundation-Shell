//%attributes = {"invisible":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_HookIsOpen ($name_t : Text) --> Boolean

// True if the method of that name is open in a Method Editor window, in any process. Foundation
//   cannot write a method that is open there, so the hook review window asks first. The test
//   reads window titles: a title equal to the name, or ending with ": " and the name, counts
//   as the method's editor. The titles it knows are English; where the editor words its title
//   differently this returns False, and Fnd_Gen_HookApply's read-back, which finds that the
//   write failed, is the safety net.

// Access: Private

// Parameters:
//   $name_t : Text : The method's name

// Returns:
//   $open_b : Boolean : True if a Method Editor window shows it

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($name_t : Text)->$open_b : Boolean

var $suffixLength_i; $titleLength_i : Integer
var $title_t; $suffix_t : Text
var $i : Integer

$suffix_t:=": "+$name_t
$suffixLength_i:=Length($suffix_t)
ARRAY LONGINT($windows_ai; 0)
WINDOW LIST($windows_ai; *)

For ($i; 1; Size of array($windows_ai))
	$title_t:=Get window title($windows_ai{$i})
	$titleLength_i:=Length($title_t)

	// Exact comparisons: "=" would honour an "@" in a name
	If (Compare strings($title_t; $name_t; sk char codes)=0)
		$open_b:=True

	Else
		If ($titleLength_i>=$suffixLength_i)
			$open_b:=($open_b || (Compare strings(Substring($title_t; ($titleLength_i-$suffixLength_i)+1); $suffix_t; sk char codes)=0))
		End if
	End if

End for
