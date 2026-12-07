//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_TextToMD5 (text{; charset}) --> Text

// Generates and returns a MD5 message digest based on the text.

// The default charset is ISO-8859-1. Pass a charset name to hash through a
//   different one, or call Fnd_Text_MD5Encoding once to change the default for
//   every subsequent call.

// ```
//   Fnd_Text_TextToMD5("abc")             -->  900150983cd24fb0d6963f7d28e17f72
//   Fnd_Text_TextToMD5($text; "UTF-8")    -->  hashed as UTF-8 instead
//   Fnd_Text_MD5Encoding("UTF-8")         -->  every later call uses UTF-8
// ```

// Access: Shared

// Parameters:
//   $textToMD5Digest_t : Text : The text from which to create the message digest
//   $inCharset_t : Text : Charset to convert the text through (optional)

// Returns:
//   $theMD5Digest_t : Text : The message digest

// Created by Dave Batton on Mar 6, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($textToMD5Digest_t : Text; $inCharset_t : Text)->$theMD5Digest_t : Text

var $charset_t : Text
var $blob_x : Blob

Fnd_Text_Init

If (Count parameters>=2)  // Override the default encoding
	$charset_t:=$inCharset_t
	
Else 
	$charset_t:=Storage.Fnd.Text.md5Encoding
	
End if 

CONVERT FROM TEXT($textToMD5Digest_t; $charset_t; $blob_x)

$theMD5Digest_t:=Generate digest($blob_x; MD5 digest)
