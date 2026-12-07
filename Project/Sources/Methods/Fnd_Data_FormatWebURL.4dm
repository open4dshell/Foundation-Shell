//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Data","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Data_FormatWebURL (url{; options}) --> Text

// Formats the URL. A URL with no scheme gets https.
// The URL is not formatted if the user holds down the Option/Alt
//   key (or other key that's been specified by the developer).

// ```
//   Fnd_Data_FormatWebURL("example.com")                      -->  https://example.com/
//   Fnd_Data_FormatWebURL("example.com"; {scheme: "http"})    -->  http://example.com/
// ```

// Object properties, with the default applied when the property is absent:

// ```
//   scheme  Text  The scheme for a URL that has none. Defaults to "https"
// ```

// Access: Shared

// Parameters:
//   $inURL_t : Text : The URL to format.
//   $inOptions_v : Variant : An options object (optional)

// Returns:
//   $formattedURL_t : Text : The formatted URL.

// Created by Dave Batton on May 12, 2004
// Modified by Dave Batton on Oct 1, 2004
//   Fixed some dumb bugs. Now formats FTP and other non-http URLs properly.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inURL_t : Text; $inOptions_v : Variant)->$formattedURL_t : Text

var $url_t; $testStr_t; $scheme_t : Text
var $slashCount_i : Integer
var $options_o : Object

$url_t:=$inURL_t
$scheme_t:="https"

Fnd_Data_Init
Fnd.Data.formatError:=0

If (Count parameters>=2)
	
	If (Value type($inOptions_v)=Is object)
		$options_o:=$inOptions_v
		
		If ($options_o.scheme#Null)
			$scheme_t:=Lowercase(String($options_o.scheme))
			
		End if 
		
	End if 
	
End if 

If (Fnd_Data_FormatBypass)
	// Don't modify it.
	
Else 
	$url_t:=Replace string($url_t; " "; "")  // Remove all spaces, just in case.
	
	If ($url_t#"")  // DB041001 - Removed old Option key check here.
		
		If ((Substring($url_t; 1; 1)#"/") & (Position("."; $url_t)=0))
			$url_t:="www."+$url_t+".com"
			
		End if 
		
		If ($url_t="ftp.@")
			$url_t:="ftp://"+$url_t
			
		End if 
		
		If (($url_t#"@://@") & (Substring($url_t; 1; 1)#"/"))  // DB041001 - Fixed
			$url_t:=$scheme_t+"://"+$url_t
			
		End if 
		
		$testStr_t:=Replace string($url_t; "/"; "")
		$slashCount_i:=Length($url_t)-Length($testStr_t)
		
		// If it's just a domain name without a specific page, make sure it ends
		//   with a slash. "http://@" does not match an https URL, which is why
		//   both are tested rather than the one.
		If ((($url_t="http://@") | ($url_t="https://@")) & ($slashCount_i<3))
			$url_t:=$url_t+"/"
			
		End if 
		
	End if 
	
End if 

$formattedURL_t:=$url_t
