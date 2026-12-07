//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatPhone (phone number{; style | options}) --> Text

// Formats a phone number. With no second parameter the number is formatted the
//   US way, 000-000-0000 or 000-0000.
// The number is not formatted if the user holds down the Option/Alt key (or
//   other key that's been specified by the developer).
// If it can't work out how to format the number it returns it unchanged and
//   sets Fnd.Data.formatError to 1, which Fnd_Data_FormatError reports.

// The second parameter has two forms:

// 1. A Longint. Accepted and ignored, giving US formatting.
// 2. An object, which is how a country or an explicit format is chosen.

// ```
//   Fnd_Data_FormatPhone("0412345678"; {country: "AU"})    -->  (0412) 345 678
//   Fnd_Data_FormatPhone("0298765432"; {country: "AU"})    -->  (02) 9876 5432
//   Fnd_Data_FormatPhone("5551234"; {format: "000.0000"})  -->  555.1234
// ```

// Object properties, with the default applied when the property is absent:

// ```
//   country  Text  "US" or "AU". Defaults to "US"
//   format   Text  An explicit 4D number format, which overrides country
//   areaCode Text  Prefixed to an 8 digit Australian number. Defaults to none
// ```

// An Australian number of 9 digits is taken to have lost its leading zero, and
//   the zero is put back.

// Access: Shared

// Parameters:
//   $inPhoneNumber_t : Text : The phone number to format
//   $inStyle_v : Variant : A legacy style Longint, or an options object (optional)

// Returns:
//   $formattedPhone_t : Text : The formatted phone number

// Created by Dave Batton on May 11, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Added note about $2 parameter in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPhoneNumber_t : Text; $inStyle_v : Variant)->$formattedPhone_t : Text

var $phoneNumber_t; $digits_t; $country_t; $format_t; $areaCode_t : Text
var $position_i : Integer
var $options_o : Object

$phoneNumber_t:=$inPhoneNumber_t

Fnd_Data_Init
Fnd.Data.formatError:=0

//MARK:- read the options

$country_t:="US"

If (Count parameters>=2)
	
	If (Value type($inStyle_v)=Is object)
		$options_o:=$inStyle_v
		
		If ($options_o.country#Null)
			$country_t:=Uppercase(String($options_o.country))
			
		End if 
		
		If ($options_o.format#Null)
			$format_t:=String($options_o.format)
			
		End if 
		
		If ($options_o.areaCode#Null)
			$areaCode_t:=String($options_o.areaCode)
			
		End if 
		
	End if 
	
	// A Longint here is the old style parameter. It never did anything.
	
End if 


//MARK:- format

If (($phoneNumber_t="") | (Fnd_Data_FormatBypass))
	// Don't modify it.
	
Else 
	
	Case of 
		: (Length($format_t)>0)  // An explicit format wins over any country rule.
			$phoneNumber_t:=Fnd_Text_FormatNumber($phoneNumber_t; $format_t)
			
		: ($country_t="AU")
			
			// Keep the digits, and the leading zero that Num would discard.
			For ($position_i; 1; Length($phoneNumber_t))
				If (($phoneNumber_t[[$position_i]]>="0") & ($phoneNumber_t[[$position_i]]<="9"))
					$digits_t:=$digits_t+$phoneNumber_t[[$position_i]]
					
				End if 
				
			End for 
			
			If ((Length($digits_t)=8) & (Length($areaCode_t)>0))
				$digits_t:=$areaCode_t+$digits_t
				
			End if 
			
			If (Length($digits_t)=9)  // The leading zero was lost somewhere upstream.
				$digits_t:="0"+$digits_t
				
			End if 
			
			Case of 
				: (Length($digits_t)#10)
					Fnd.Data.formatError:=1
					
				: ($digits_t="04@")  // Mobile.
					$phoneNumber_t:="("+Substring($digits_t; 1; 4)+") "+Substring($digits_t; 5; 3)+" "+Substring($digits_t; 8; 3)
					
				: ($digits_t="0@")  // Landline, with its area code.
					$phoneNumber_t:="("+Substring($digits_t; 1; 2)+") "+Substring($digits_t; 3; 4)+" "+Substring($digits_t; 7; 4)
					
				Else 
					Fnd.Data.formatError:=1
			End case 
			
		: (Length(Fnd_Text_FormatNumber($phoneNumber_t; ""))=10)
			$phoneNumber_t:=Fnd_Text_FormatNumber($phoneNumber_t; "000-000-0000")
			
		: (Length(Fnd_Text_FormatNumber($phoneNumber_t; ""))=7)
			$phoneNumber_t:=Fnd_Text_FormatNumber($phoneNumber_t; "000-0000")
			
		Else 
			Fnd.Data.formatError:=1
	End case 
	
End if 

$formattedPhone_t:=$phoneNumber_t
