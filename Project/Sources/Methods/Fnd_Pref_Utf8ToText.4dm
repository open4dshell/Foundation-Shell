//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pref","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pref_Utf8ToText (text) --> Text

// Undoes the byte-pair expansion the old preferences writer applied to every
// character above 127, so a value read from a legacy preferences file comes
// back as what was stored rather than doubled.

// Two adjacent characters whose codes are a UTF-8 two-byte sequence become the
// one character they encode. Anything else is passed through, so text that was
// never doubled is returned unchanged and the method is safe to run over a
// whole file.

// Characters above U+07FF cannot be recovered: the old writer had no room for
// them and produced a first "byte" above 255, which is not a sequence this can
// read. They are left as they are.

// Access: Private

// Parameters:
//   $source_t : Text : Text read from a legacy preferences file

// Returns:
//   $text_t : Text : The same text with any doubled characters collapsed

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($source_t : Text)->$text_t : Text

var $parts_c : Collection
var $index_i; $length_i; $lead_i; $trail_i : Integer

$length_i:=Length($source_t)

If ($length_i=0)
	return ""
End if

$parts_c:=New collection
$index_i:=1

While ($index_i<=$length_i)

	$lead_i:=Character code($source_t[[$index_i]])
	$trail_i:=($index_i<$length_i) ? Character code($source_t[[$index_i+1]]) : 0

	// 0xC2 to 0xDF is the whole range the old writer could produce as a lead:
	//   it built one from 0xC0 | (code >> 6) for codes 0x80 to 0x07FF. 0xC0 and
	//   0xC1 are unreachable, so a real A-grave followed by something in the
	//   continuation range is not mistaken for a sequence.
	If (($lead_i>=0xC2) & ($lead_i<=0xDF) & ($trail_i>=0x80) & ($trail_i<=0xBF))

		// Multiplied rather than shifted left. Fnd_Pref_Iso2Utf8 uses >>, so that
		//   one is known to compile here; << appears nowhere in the project and
		//   for a five bit lead the two say the same thing.
		$parts_c.push(Char((($lead_i & 0x1F)*64) | ($trail_i & 0x3F)))
		$index_i:=$index_i+2

	Else
		$parts_c.push($source_t[[$index_i]])
		$index_i:=$index_i+1

	End if

End while

// Joined once. Concatenating each character onto the result is what makes this
//   shape quadratic.
$text_t:=$parts_c.join("")
