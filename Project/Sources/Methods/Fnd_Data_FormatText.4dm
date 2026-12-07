//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatText (text{; options}) --> Text

// Strips any extra spaces before and after the text, removes double spaces
//   within the text, then capitalizes the first letter of each word, unless the
//   user holds down the Option/Alt key (or other bypass key that's been
//   specified by the developer).

// The optional second parameter is an object, for the cases where title case is
//   the wrong answer — a surname entered in capitals, a product code, an email
//   address that must stay lowercase.

// ```
//   Fnd_Data_FormatText("  john   smith ")                  -->  John Smith
//   Fnd_Data_FormatText("MacDonald"; {case: "none"})        -->  MacDonald
//   Fnd_Data_FormatText("Me@Here.COM"; {case: "lower"})     -->  me@here.com
// ```

// Object properties, with the default applied when the property is absent:

// ```
//   case        Text     "title", "upper", "lower" or "none". Defaults to "title"
//   stripSpaces Boolean  Whether to strip the spaces first. Defaults to True
// ```

// Access: Shared

// Parameters:
//   $inTheText_t : Text : The text to capitalize
//   $inOptions_v : Variant : An options object (optional)

// Returns:
//   $theText_t : Text : The capitalized text

// Created by Dave Batton on May 11, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTheText_t : Text; $inOptions_v : Variant)->$theText_t : Text

var $case_t : Text
var $options_o : Object
var $stripSpaces_b : Boolean

$theText_t:=$inTheText_t

Fnd_Data_Init
Fnd.Data.formatError:=0

$case_t:="title"
$stripSpaces_b:=True

If (Count parameters>=2)
	
	If (Value type($inOptions_v)=Is object)
		$options_o:=$inOptions_v
		
		If ($options_o.case#Null)
			$case_t:=Lowercase(String($options_o.case))
			
		End if 
		
		If ($options_o.stripSpaces#Null)
			$stripSpaces_b:=Bool($options_o.stripSpaces)
			
		End if 
		
	End if 
	
End if 


If (Fnd_Data_FormatBypass)
	// Don't modify it.
	
Else 
	
	If ($stripSpaces_b)
		$theText_t:=Fnd_Text_StripSpaces($theText_t; 1+2+4)  // Strip leading, trailing, and inline spaces.
		
	End if 
	
	Case of 
		: ($case_t="title")
			$theText_t:=Fnd_Text_Capitalize($theText_t)
			
		: ($case_t="upper")
			$theText_t:=Uppercase($theText_t)
			
		: ($case_t="lower")
			$theText_t:=Lowercase($theText_t)
			
		: ($case_t="none")
			// Left as it was typed.
			
		Else 
			Fnd.Data.formatError:=1
	End case 
	
End if 
