//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_XmlParse (element; state)

// Parses the XML reference into an array of element IDs and a 2D array of values.

// Reads the legacy property list only. Nothing writes that format any more, so
// this is the conversion path and not a round trip.

// Access: Private

// Parameters: 
//   $inElement_t : Text   : A 4D XML reference
//   $state_o     : Object : The parser's state, shared by every level of the recursion:
//                           lastKey, windowPrefName, left, top, right, bottom (Fnd_Pref_LoadLegacyPrefs makes it)

// Returns: Nothing

// Created by Dave Batton on May 19, 2003
// Modified by Dave Batton on Dec 14, 2005
//   Now decodes reserved XML characters.
// Modified by Dave Batton on Feb 7, 2006
//   Added support for real number variables.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inElement_t : Text; $state_o : Object)

Fnd_Gen_Trace

var $element_t; $elementName_t; $elementValue_t : Text

$element_t:=$inElement_t
Fnd.Pref.XMLElement_t:=$element_t  // Set this for the Fnd_Pref_ErrorHandler method.

DOM GET XML ELEMENT NAME($element_t; $elementName_t)
DOM GET XML ELEMENT VALUE($element_t; $elementValue_t)

$elementValue_t:=Fnd_Pref_XmlDecode($elementValue_t)  // DB051214 - Added

// Every key and value in the file was run through Fnd_Pref_Iso2Utf8 on the way
//   out, which expanded each character above 127 into the two characters of its
//   UTF-8 form, and 4D encoded those two as UTF-8 again. So they come back
//   doubled. Undone here, at the one point every legacy value passes through.
//   Text that was never doubled is returned unchanged.
$elementValue_t:=Fnd_Pref_Utf8ToText($elementValue_t)

Case of 
	: ($elementName_t="dict")
		$state_o.left:=-999
		$state_o.top:=-999
		$state_o.right:=-999
		$state_o.bottom:=-999
		$state_o.windowPrefName:=$state_o.lastKey
		
	: ($elementName_t="key")
		$state_o.lastKey:=$elementValue_t
		
	: ($elementName_t="string")
		Fnd_Pref_SetValue($state_o.lastKey; Is text; $elementValue_t; Fnd_Pref_Local)
		$elementValue_t:=Fnd_Pref_XmlDecode($elementValue_t)  // DB051214 - Added
		
	: ($elementName_t="json")
		Fnd_Pref_SetValue($state_o.lastKey; Is object; $elementValue_t; Fnd_Pref_Local)
		$elementValue_t:=Fnd_Pref_XmlDecode($elementValue_t)  // DB051214 - Added
		
	: (($elementName_t="true") | ($elementName_t="false"))
		Fnd_Pref_SetValue($state_o.lastKey; Is boolean; $elementName_t; Fnd_Pref_Local)
		
	: ($elementName_t="integer")
		Case of 
			: ($state_o.lastKey="left")
				$state_o.left:=Num($elementValue_t)
			: ($state_o.lastKey="top")
				$state_o.top:=Num($elementValue_t)
			: ($state_o.lastKey="right")
				$state_o.right:=Num($elementValue_t)
			: ($state_o.lastKey="bottom")
				$state_o.bottom:=Num($elementValue_t)
			Else   // Just a regular integer.
				Fnd_Pref_SetValue($state_o.lastKey; Is longint; $elementValue_t; Fnd_Pref_Local)
		End case 
		
	: ($elementName_t="real")  // DB060207 - New type.
		Fnd_Pref_SetValue($state_o.lastKey; Is real; $elementValue_t; Fnd_Pref_Local)
End case 

$element_t:=DOM Get first child XML element($element_t)
While (OK=1)
	Fnd_Pref_XmlParse($element_t; $state_o)  // Recursion, with the same state object
	$element_t:=DOM Get next sibling XML element($element_t)
End while 

If (($state_o.windowPrefName#"") & ($state_o.left#-999) & ($state_o.top#-999) & ($state_o.right#-999) & ($state_o.bottom#-999))
	$elementValue_t:=String($state_o.left)+", "+String($state_o.top)+", "+String($state_o.right)+", "+String($state_o.bottom)
	Fnd_Pref_SetValue($state_o.windowPrefName; -1; $elementValue_t; Fnd_Pref_Local)
	$state_o.windowPrefName:=""
	$state_o.left:=-999
	$state_o.top:=-999
	$state_o.right:=-999
	$state_o.bottom:=-999
End if 
