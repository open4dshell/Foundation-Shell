//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_GetExtraWidth --> Number

// Returns the extra width needed to display the Find dialog so none of the text in the 
//   pop-up menus gets truncated.
// Lots of stuff is hard-coded here because we can't get it procedurally.  :-(

// Access: Private

// Parameters: None

// Returns: 
//   $extraWidth_i : Longint : The extra width required

// Created by Dave Batton on Feb 27, 2005
// Modified by Dave Batton on May 13, 2005
//   Now calls the new Fnd_Find_BestPopupSize method to figure out the best object sizes.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE()->$extraWidth_i : Integer

var $fieldNamesPopupObjectWidth_i; $operatorsPopupObjectWidth_i; $bestWidth_i : Integer
var $nil_ptr : Pointer

// Remember, this is called before the window is displayed, so we can't
//   use BEST OBJECT SIZE or GET OBJECT RECT.
$fieldNamesPopupObjectWidth_i:=145
$operatorsPopupObjectWidth_i:=138

$extraWidth_i:=0

$bestWidth_i:=Fnd_Find_BestPopupSize($nil_ptr; "Fnd_Find_FieldNames_at")
If ($bestWidth_i>$fieldNamesPopupObjectWidth_i)
	$extraWidth_i:=$extraWidth_i+$bestWidth_i-$fieldNamesPopupObjectWidth_i
End if 

$bestWidth_i:=Fnd_Find_BestPopupSize($nil_ptr; "Fnd_Find_OperatorStrs_at")
If ($bestWidth_i>$operatorsPopupObjectWidth_i)
	$extraWidth_i:=$extraWidth_i+$bestWidth_i-$operatorsPopupObjectWidth_i
End if 
