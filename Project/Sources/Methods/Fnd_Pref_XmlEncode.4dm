//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_XmlEncode (text) --> Text

// Encodes reserved XML characters. For example, > is converted to &gt;
// Unlike HTML encoding, this routine only handles reserved XML characters,
//   since accented characters are handled by the UTF-8 encoding.
// Call Fnd_Pref_XmlDecode to reverse the process.

// Nothing writes with this any more - the preferences file is JSON, which needs
// no escaping of its own. It is kept as the reference Fnd_Pref_XmlDecode is
// checked against, that one still being live in the legacy reader, and retires
// when the legacy reader does.

// Access: Private

// Parameters: 
//   $inText_t : Text : An unencoded text string

// Returns: 
//   $text_t : Text : The encoded text string

// Created by Dave Batton on Dec 13, 2005
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($inText_t : Text)->$text_t : Text

$text_t:=$inText_t

$text_t:=Replace string($text_t; "&"; "&amp;")  // This one must be done first.
$text_t:=Replace string($text_t; "<"; "&lt;")
$text_t:=Replace string($text_t; ">"; "&gt;")
$text_t:=Replace string($text_t; Char(Double quote); "&quot;")
$text_t:=Replace string($text_t; Char(Quote); "&apos;")
