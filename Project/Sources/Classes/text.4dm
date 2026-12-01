/*  text
 Created by: Wayne Stewart (Claude Opus 5) (2026-08-13)
 WBS, 2026-09-12 - Expose existing whitespace trim through the class.
 ------------------
The Fnd_Text module as a class, so a host can reach it through the class store
instead of the method names.

Status: a first step, not a complete API. This class covers part of the
Fnd_Text module and shows the direction Foundation's code is taking; the
Fnd_Text_ methods remain the complete, supported interface, and more
functions will follow in later releases.

 In a host:        cs.fnd.text.new().capitalize("hello world")
 Inside Foundation: cs.text.new().capitalize("hello world")

The namespace is the "Component namespace in the class store" setting, which is
"fnd" here. It governs how the host sees these classes; inside the component
they are plain cs.<name>.

Design decisions and assumptions:
- Every function delegates to the Fnd_Text_ method of the same behaviour. The
  methods remain the implementation, so the class cannot drift from them and
  adds no behavioural risk. The direction can invert later, one function at a
  time, without either API changing.
- Stateless, so new() is cheap and instances are interchangeable. Module state
  lives in Storage.Fnd.Text, shared by both routes.
- 4D 20 LTS has no singletons, so a host instantiates: cs.fnd.text.new(). From
  21 a shared singleton would allow cs.fnd.text.me, and the functions below
  would not change.
- Named for what they do rather than transcribing the method names, so
  Fnd_Text_TextToMD5 becomes toMD5 and Fnd_Text_Base64ToText becomes fromBase64.
*/

property version_t : Text
property name_t : Text

Class constructor
	This.version_t:="7.0"
	This.name_t:="Foundation Text"
	
	//MARK:- module
	
Function info($infoRequested_t : Text)->$result_t : Text
	// The module's own labels — "name" and "version".
	$result_t:=Fnd_Text_Info($infoRequested_t)
	
	//MARK:- capitalisation and spacing
	
Function capitalize($theText_t : Text; $options_i : Integer)->$result_t : Text
	// Book title capitalisation. Option 4 skips the exclude word list.
	If (Count parameters>=2)
		$result_t:=Fnd_Text_Capitalize($theText_t; $options_i)
		
	Else 
		$result_t:=Fnd_Text_Capitalize($theText_t)
		
	End if 
	
Function capitalizeExclude($words_c : Collection)->$result_c : Collection
	// Pass a collection to replace the exclude word list, or nothing to read it.
	ARRAY TEXT($words_at; 0)
	var $word_t : Text
	
	If (Count parameters>=1)
		
		For each ($word_t; $words_c)
			APPEND TO ARRAY($words_at; $word_t)
			
		End for each 
		
	End if 
	
	Fnd_Text_CapitalizeExclude(->$words_at)
	
	$result_c:=New collection
	
	For each ($word_t; Storage.Fnd.Text.capExcludeWords)
		$result_c.push($word_t)
		
	End for each 
	
Function padSpaces($theText_t : Text; $length_i : Integer)->$result_t : Text
	// Pads with spaces, or truncates, to exactly $length_i characters.
	$result_t:=Fnd_Text_PadSpaces($theText_t; $length_i)
	
Function stripSpaces($theText_t : Text; $options_i : Integer; $altSpaces_t : Text)->$result_t : Text
	// 1 leading, 2 trailing, 4 doubles, added together. Default is 1+2.
	Case of 
		: (Count parameters>=3)
			$result_t:=Fnd_Text_StripSpaces($theText_t; $options_i; $altSpaces_t)
			
		: (Count parameters>=2)
			$result_t:=Fnd_Text_StripSpaces($theText_t; $options_i)
			
		Else 
			$result_t:=Fnd_Text_StripSpaces($theText_t)
			
	End case 
	
Function trim($theText_t : Text)->$result_t : Text
	// Trim both ends using Fnd_Text_Trim's whitespace set; preserve NBSP.
	$result_t:=Fnd_Text_Trim($theText_t)

Function wrap($theText_t : Text; $lineLength_i : Integer)->$result_t : Text
	// Wraps at the last space before the limit, joined by carriage returns.
	$result_t:=Fnd_Text_Wrap($theText_t; $lineLength_i)
	
	//MARK:- comparison and formatting
	
Function equalStrings($stringOne_t : Text; $stringTwo_t : Text)->$result_b : Boolean
	// Case and diacritic sensitive, unlike 4D's = operator.
	$result_b:=Fnd_Text_EqualStrings($stringOne_t; $stringTwo_t)
	
Function formatNumber($theNumber_t : Text; $theFormat_t : Text)->$result_t : Text
	// Strips punctuation from the number, then applies the 4D number format.
	$result_t:=Fnd_Text_FormatNumber($theNumber_t; $theFormat_t)
	
	//MARK:- digests and encoding
	
Function toMD5($theText_t : Text; $charset_t : Text)->$result_t : Text
	// Defaults to ISO-8859-1, which is what Foundation has always hashed.
	If (Count parameters>=2)
		$result_t:=Fnd_Text_TextToMD5($theText_t; $charset_t)
		
	Else 
		$result_t:=Fnd_Text_TextToMD5($theText_t)
		
	End if 
	
Function md5Encoding($charset_t : Text)->$result_t : Text
	// Sets the charset every later toMD5 uses, or reads it when passed nothing.
	If (Count parameters>=1)
		$result_t:=Fnd_Text_MD5Encoding($charset_t)
		
	Else 
		$result_t:=Fnd_Text_MD5Encoding
		
	End if 
	
Function toBase64($theText_t : Text)->$result_t : Text
	// Base64 on one line: BASE64 ENCODE does not wrap at 76 characters.
	$result_t:=Fnd_Text_TextToBase64($theText_t)
	
Function fromBase64($theText_t : Text)->$result_t : Text
	// The reverse of toBase64.
	$result_t:=Fnd_Text_Base64ToText($theText_t)
	
Function encodeBase64($theBlob_x : Blob)->$result_x : Blob
	// Takes and returns a blob, rather than the pointer the method wants.
	$result_x:=$theBlob_x
	Fnd_Text_EncodeBase64Blob(->$result_x)
	
Function decodeBase64($theBlob_x : Blob)->$result_x : Blob
	// Takes and returns a blob, rather than the pointer the method wants.
	$result_x:=$theBlob_x
	Fnd_Text_DecodeBase64Blob(->$result_x)
	