//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Text","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Text_MD5Encoding ({charset}) --> Text

// Sets the charset Fnd_Text_TextToMD5 converts text through before hashing it,
//   for every subsequent call that does not name one itself.
// Returns the charset currently in force.

// The default is "ISO-8859-1". Call this once at startup to change it:

// ```
//   Fnd_Text_MD5Encoding("UTF-8")
// ```

// ASCII hashes the same under either, so this only affects text carrying
//   characters above 127. Changing it invalidates any stored digest of such text.

// The setting is shared, so it applies to every process in the host.

// Access: Shared

// Parameters:
//   $inCharset_t : Text : The charset name, as CONVERT FROM TEXT understands it (optional)

// Returns:
//   $charset_t : Text : The charset now in force

// Created by Wayne Stewart (Claude) on 2026-08-13
// ----------------------------------------------------

#DECLARE($inCharset_t : Text)->$charset_t : Text

Fnd_Text_Init

If (Count parameters>=1)
	Use (Storage.Fnd.Text)
		Storage.Fnd.Text.md5Encoding:=$inCharset_t
	End use 
	
End if 

$charset_t:=Storage.Fnd.Text.md5Encoding
