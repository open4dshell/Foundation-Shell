//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_XmlDecode (text) --> Text

// Decodes reserved XML characters. For example, &gt; is converted to >.
// Unlike HTML encoding, this routine only handles reserved XML characters,
//   since accented characters are handled by the UTF-8 encoding.
// Call Fnd_Pref_XmlEncode to reverse the process.

// Access: Private

// Parameters: 
//   $inText_t : Text : An encoded text string

// Returns: 
//   $text_t : Text : The unencoded text string

// Created by Dave Batton on Dec 13, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inText_t : Text)->$text_t : Text

$text_t:=$inText_t

$text_t:=Replace string($text_t; "&lt;"; "<")
$text_t:=Replace string($text_t; "&gt;"; ">")
$text_t:=Replace string($text_t; "&quot;"; Char(Double quote))
$text_t:=Replace string($text_t; "&apos;"; Char(Quote))
$text_t:=Replace string($text_t; "&amp;"; "&")  // Best if done last.
