//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Rec","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Rec_BestPopupSize (->popup array{; form object name}) --> Number

// Returns the best object width to use for a pop-up menu form object.

// Access: Private

// Parameters: 
//   $array_ptr : Pointer : The array associated with the popup (ignored when an object name is given)
//   $inObjectName_t : Text : "Fnd_Rec_FieldNames_at" or "Fnd_Rec_Values_at", the Modify dialog's pop-ups (optional)

// Returns: 
//   $bestPopupSize_i : Longint : The best object size for the pop-up

// Created by Dave Batton on Dec 5, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($array_ptr : Pointer; $inObjectName_t : Text)->$bestPopupSize_i : Integer

var $fontSize_i; $textWidth_i; $maxTextWidth_i; $originalValue_i; $endCapSize_i; $i : Integer
var $fontName_t : Text
var $texts_c : Collection

If (Is Windows)
	$fontName_t:="Tahoma"
	$fontSize_i:=12
	$endCapSize_i:=40
Else 
	$fontName_t:="Lucida Grande"
	$fontSize_i:=13
	$endCapSize_i:=40
End if 

$maxTextWidth_i:=0

Case of 
	: ((Count parameters>=2) && ($inObjectName_t="Fnd_Rec_FieldNames_at"))
		$texts_c:=Fnd.Rec.FieldNames_c
		
	: ((Count parameters>=2) && ($inObjectName_t="Fnd_Rec_Values_at"))
		$texts_c:=Fnd.Rec.Values_c
		
	Else   // Any other pop-up, given as an array.
		$originalValue_i:=$array_ptr->  // So we preserve the selected element.
		$maxTextWidth_i:=Fnd_Gen_GetArrayWidth($array_ptr; $fontName_t; $fontSize_i; Plain)
		$array_ptr->:=$originalValue_i  // Restore the original value.
End case 

If ($texts_c#Null)
	For ($i; 0; ($texts_c.length-1))
		$textWidth_i:=Fnd_Ext_TextWidth($texts_c[$i]; $fontName_t; $fontSize_i; Plain)
		If ($textWidth_i>$maxTextWidth_i)
			$maxTextWidth_i:=$textWidth_i
		End if 
	End for 
End if 

$bestPopupSize_i:=$maxTextWidth_i+$endCapSize_i
