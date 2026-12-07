//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatPostalCode (postal code{; style | options}) --> Text

// Formats a text value into a postal code. If it can't work out how to format
//   it then it returns the postal code unchanged and sets Fnd.Data.formatError
//   to 1, which Fnd_Data_FormatError reports.
// Anything that is not a letter or a digit is removed first.

// With no second parameter the country is deduced from the value: five or nine
//   digits is a US ZIP code, and a six character
//   letter-digit-letter-digit-letter-digit value is Canadian.

// The second parameter has two forms:

// 1. A Longint. Accepted and ignored.
// 2. An object naming the country, which skips the deduction.

// ```
//   Fnd_Data_FormatPostalCode("k1a0b1"; {country: "CA"})  -->  K1A 0B1
//   Fnd_Data_FormatPostalCode("3000"; {country: "AU"})    -->  3000
// ```

// Object properties, with the default applied when the property is absent:

// ```
//   country  Text  "US", "CA" or "AU". Defaults to deducing it from the value
// ```

// Access: Shared

// Parameters:
//   $inPostalCode_t : Text : The postal code to format
//   $inStyle_v : Variant : A legacy style Longint, or an options object (optional)

// Returns:
//   $formattedPostalCode_t : Text : The formatted postal code

// Created by Dave Batton on May 12, 2004
// Modified by Gary Boudreaux on Dec 21, 2008
//   Added explanation to $2 description in header
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inPostalCode_t : Text; $inStyle_v : Variant)->$formattedPostalCode_t : Text

var $postalCode_t; $country_t : Text
var $position_i; $characterCode_i : Integer
var $options_o : Object
var $canadian_b; $allDigits_b : Boolean

$postalCode_t:=$inPostalCode_t

Fnd_Data_Init
Fnd.Data.formatError:=0

//MARK:- read the options

If (Count parameters>=2)
	
	If (Value type($inStyle_v)=Is object)
		$options_o:=$inStyle_v
		
		If ($options_o.country#Null)
			$country_t:=Uppercase(String($options_o.country))
			
		End if 
		
	End if 
	
	// A Longint here is the old style parameter. It never did anything.
	
End if 


If (Fnd_Data_FormatBypass)
	// Don't modify it.
	
Else 
	
	//MARK:- keep only letters and digits
	
	$position_i:=1
	While ($position_i<=Length($postalCode_t))
		
		If (($postalCode_t[[$position_i]]<"a") | ($postalCode_t[[$position_i]]>"z")) & (($postalCode_t[[$position_i]]<"0") | ($postalCode_t[[$position_i]]>"9"))
			$postalCode_t:=Delete string($postalCode_t; $position_i; 1)
			
		Else 
			$position_i:=$position_i+1
			
		End if 
		
	End while 
	
	//MARK:- classify what is left
	
	// Canadian codes are letter digit letter digit letter digit. Tested by
	//   character code, because 4D's text comparison is case insensitive and
	//   would let a digit through a ("a" to "z") range test.
	$canadian_b:=(Length($postalCode_t)=6)
	$allDigits_b:=(Length($postalCode_t)>0)
	
	For ($position_i; 1; Length($postalCode_t))
		$characterCode_i:=Character code($postalCode_t[[$position_i]])
		
		If (($characterCode_i<48) | ($characterCode_i>57))
			$allDigits_b:=False
			
			If (($position_i%2)=0)  // An even position must be a digit.
				$canadian_b:=False
				
			Else 
				$canadian_b:=$canadian_b & ((($characterCode_i>=65) & ($characterCode_i<=90)) | (($characterCode_i>=97) & ($characterCode_i<=122)))
				
			End if 
			
		Else 
			
			If (($position_i%2)=1)  // An odd position must be a letter.
				$canadian_b:=False
				
			End if 
			
		End if 
		
	End for 
	
	//MARK:- format
	
	Case of 
		: ($postalCode_t="")  // Nothing was entered, so there is nothing to do.
			
		: ($country_t="AU")
			
			If (($allDigits_b) & (Length($postalCode_t)=4))
				// Already in its only form.
				
			Else 
				Fnd.Data.formatError:=1
				
			End if 
			
		: ($country_t="CA")
			
			If ($canadian_b)
				$postalCode_t:=Uppercase(Insert string($postalCode_t; " "; 4))
				
			Else 
				Fnd.Data.formatError:=1
				
			End if 
			
		: (($allDigits_b) & (Length($postalCode_t)=5))
			$postalCode_t:=Fnd_Text_FormatNumber($postalCode_t; "00000")
			
		: (($allDigits_b) & (Length($postalCode_t)=9))
			$postalCode_t:=Fnd_Text_FormatNumber($postalCode_t; "00000-0000")
			
		: ($country_t="US")  // Named explicitly, so the Canadian form is not offered.
			Fnd.Data.formatError:=1
			
		: ($canadian_b)
			$postalCode_t:=Uppercase(Insert string($postalCode_t; " "; 4))
			
		Else 
			Fnd.Data.formatError:=1
	End case 
	
End if 

$formattedPostalCode_t:=$postalCode_t
