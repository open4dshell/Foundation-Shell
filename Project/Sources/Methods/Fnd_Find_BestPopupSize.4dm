//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Find","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Find_BestPopupSize (->popup array{; form object name}) --> Number

// Returns the best object width to use for a pop-up menu form object.

// Access: Private

// Parameters: 
//   $array_ptr : Pointer : The array associated with the popup (ignored when an object name is given)
//   $inObjectName_t : Text : "Fnd_Find_FieldNames_at" or "Fnd_Find_OperatorStrs_at", the Find dialog's pop-ups (optional)

// Returns: 
//   $bestPopupSize_i : Longint : The best object size for the pop-up

// Created by Dave Batton on May 13, 2005
// Modified by Dave Batton on Jun 2, 2005
//   Added a fix so that calculating the size for the Operators pop-up
//   won't mess up the current element in the Field Names array.
// Modified by Dave Batton on Dec 8, 2005
//   Replaced the call to Fnd_Find_GetArrayWidth with a call to Fnd_Gen_GetArrayWidth..
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($array_ptr : Pointer; $inObjectName_t : Text)->$bestPopupSize_i : Integer

var $fontSize_i; $fieldType_i; $i; $textWidth_i; $maxTextWidth_i; $endCapSize_i : Integer
var $fontName_t; $fieldTypesCalculated_t : Text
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
	: ((Count parameters>=2) && ($inObjectName_t="Fnd_Find_OperatorStrs_at"))  // We need special handling for this pop-up, since its values change with the field type.
		$texts_c:=New collection
		$fieldTypesCalculated_t:=""  // We build a string of field type numbers as we calculate them.
		For ($i; 0; (Fnd.Find.FieldTypes_c.length-1))
			$fieldType_i:=Fnd.Find.FieldTypes_c[$i]
			If (Position(String($fieldType_i); $fieldTypesCalculated_t)=0)  // If we haven't already done this one...
				Fnd_Find_UpdateOperators($i)  // Called without the form, so only Fnd.Find's operator collections change.
				$texts_c.combine(Fnd.Find.OperatorStrs_c)
				Case of 
					: (($fieldType_i=Is alpha field) | ($fieldType_i=Is text))  // These types use the same operators.
						$fieldTypesCalculated_t:=$fieldTypesCalculated_t+" 0 2"  // Save some time by not repeating the other.
					: (($fieldType_i=Is integer) | ($fieldType_i=Is longint) | ($fieldType_i=Is real))
						$fieldTypesCalculated_t:=$fieldTypesCalculated_t+" 1 8 9"
					: (($fieldType_i=Is date) | ($fieldType_i=Is time))
						$fieldTypesCalculated_t:=$fieldTypesCalculated_t+" 4 11"
					Else 
						$fieldTypesCalculated_t:=$fieldTypesCalculated_t+" "+String($fieldType_i)
				End case 
			End if 
		End for 
		
	: ((Count parameters>=2) && ($inObjectName_t#""))  // The field names pop-up.
		$texts_c:=Fnd.Find.FieldNames_c
		
	Else   // Any other pop-up, given as an array.
		$textWidth_i:=Fnd_Gen_GetArrayWidth($array_ptr; $fontName_t; $fontSize_i; Plain)
		If ($textWidth_i>$maxTextWidth_i)
			$maxTextWidth_i:=$textWidth_i
		End if 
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
