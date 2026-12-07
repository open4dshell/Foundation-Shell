//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reg","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reg_FeatureEntry ($inFeatureCode_t : Text) --> $entry_o : Object

// The feature's entry in Storage.Fnd.Reg.features, made if it is not there yet:
//   a shared object {code; name; buyNowURL; demoMessage}. An empty code means
//   the default feature. Keys are the code in upper case, so lookups ignore case
//   as the old Find in array did. Replaces Fnd_Reg_FeatureCodeIndex.

// Access: Private

// Parameters:
//   $inFeatureCode_t : Text : The feature code, or "" for the default

// Returns:
//   $entry_o : Object : The shared entry; change it inside Use

// Created by Wayne Stewart (Claude) (2026-11-09)
//     FND-35
// ----------------------------------------------------

#DECLARE($inFeatureCode_t : Text)->$entry_o : Object

var $code_t; $key_t : Text

Fnd_Reg_Init

$code_t:=($inFeatureCode_t="") ? String(Storage.Fnd.Reg.defaultFeatureCode) : $inFeatureCode_t
$key_t:=Uppercase($code_t)

If (Storage.Fnd.Reg.features[$key_t]=Null)
	Use (Storage.Fnd.Reg.features)
		If (Storage.Fnd.Reg.features[$key_t]=Null)  // Re-tested inside the lock, in case two processes arrive together.
			Storage.Fnd.Reg.features[$key_t]:=New shared object("code"; $code_t; "name"; "Feature: "+$code_t; "buyNowURL"; ""; "demoMessage"; "")
		End if 
	End use 
End if 

$entry_o:=Storage.Fnd.Reg.features[$key_t]
