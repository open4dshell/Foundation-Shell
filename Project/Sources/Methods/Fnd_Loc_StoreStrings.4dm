//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_StoreStrings ($moduleName_t : Text; $codes_ptr : Pointer; $strings_ptr : Pointer)

// Puts a module's strings on Storage.Fnd.Loc.modules, replacing whatever was
//   there: one shared object keyed by lowercased lookup code. Lowercasing keeps
//   the lookups case-insensitive, as Find in array was; where a code appears
//   twice the first wins, as Find in array did. Blank codes and the lists' group
//   lines ("  ` …") are skipped. An empty module is stored too, so the next lookup does
//   not try to load it again.

// Access: Private

// Parameters:
//   $moduleName_t : Text : The module (component) the strings belong to
//   $codes_ptr : Pointer : A text array of lookup codes
//   $strings_ptr : Pointer : A text array of the localized strings, element for element

// Returns:
//   Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// ----------------------------------------------------

#DECLARE($moduleName_t : Text; $codes_ptr : Pointer; $strings_ptr : Pointer)

var $strings_o : Object
var $element_i; $count_i : Integer
var $code_t : Text

$strings_o:=New object
$count_i:=Size of array($codes_ptr->)
If (Size of array($strings_ptr->)<$count_i)
	$count_i:=Size of array($strings_ptr->)
End if

For ($element_i; 1; $count_i)
	$code_t:=Lowercase($codes_ptr->{$element_i})
	If (($code_t#"") & ($code_t#"  `@") & ($strings_o[$code_t]=Null))  // Not the lists' group lines, which start with two spaces and a backquote.
		$strings_o[$code_t]:=$strings_ptr->{$element_i}
	End if
End for

Use (Storage.Fnd.Loc)
	Storage.Fnd.Loc.modules[Lowercase($moduleName_t)]:=OB Copy($strings_o; ck shared; Storage.Fnd.Loc)
End use
