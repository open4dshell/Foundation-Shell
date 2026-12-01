//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Text

// Unit tests for the Fnd_Text module — every public method, in one place.
// Run from the IDE, or headlessly through Fnd_FCS_TestRunner.

// Written before the module is touched, so it pins what the code does today.
// The MD5 and Base64 sections matter most: they are what proves a switch to
// Generate digest and BASE64 ENCODE keeps every existing digest identical,
// including for text the old code encoded as Mac Roman rather than UTF-8.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-13
//     Absorbs Fnd_Test_StripSpaces, which is now this method's StripSpaces section
// ----------------------------------------------------

var $result_t; $tab_t; $nbsp_t; $cr_t; $lf_t; $vt_t; $ff_t; $accented_t; $roundTrip_t : Text
var $sample_t; $old_t; $new_t; $expected_t : Text
var $position_i : Integer
var $blob_x : Blob
var $corpus_c; $words_c; $lines_c : Collection
var $text_o : cs.text

$tab_t:=Char(Tab)
$nbsp_t:=Char(160)
$cr_t:=Char(Carriage return)
$lf_t:=Char(Line feed)
$vt_t:=Char(11)
$ff_t:=Char(12)
$accented_t:="caf"+Char(233)  // é as a single character, whatever the file encoding

Fnd_Text_Init

//MARK:- module state

$result_t:=Fnd_Text_Info("version")
Fnd_Test_Assert($result_t="6.0"; "the version should be \"6.0\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should say so but gave \""+$result_t+"\"")

//MARK:- Fnd_Text_StripSpaces

$result_t:=Fnd_Text_StripSpaces("  a b  ")
Fnd_Test_Assert($result_t="a b"; "should be \"a b\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_StripSpaces("  ab  "; 1)
Fnd_Test_Assert($result_t="ab  "; "leading only should leave the trailing spaces")

$result_t:=Fnd_Text_StripSpaces("  ab  "; 2)
Fnd_Test_Assert($result_t="  ab"; "trailing only should leave the leading spaces")

$result_t:=Fnd_Text_StripSpaces("a    b"; 4)
Fnd_Test_Assert($result_t="a b"; "doubles should collapse to one but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_StripSpaces($tab_t+"ab"+$tab_t; 3; $tab_t)
Fnd_Test_Assert($result_t="ab"; "tabs should strip when listed")

$result_t:=Fnd_Text_StripSpaces($tab_t+"ab"; 3)
Fnd_Test_Assert($result_t=($tab_t+"ab"); "a tab should survive when only spaces are listed")

$result_t:=Fnd_Text_StripSpaces($tab_t+" "+$tab_t+"ab"+" "+$tab_t; 3; " "+$tab_t)
Fnd_Test_Assert($result_t="ab"; "a mixed leading and trailing run should strip fully but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_StripSpaces($nbsp_t+"ab"+$nbsp_t; 3)
Fnd_Test_Assert($result_t=($nbsp_t+"ab"+$nbsp_t); "nbsp should survive when it is not listed")

$result_t:=Fnd_Text_StripSpaces($nbsp_t+" ab "+$nbsp_t; 3; " "+$nbsp_t)
Fnd_Test_Assert($result_t="ab"; "nbsp should strip when it is listed")

$result_t:=Fnd_Text_StripSpaces("")
Fnd_Test_Assert($result_t=""; "an empty string should come back empty")

$result_t:=Fnd_Text_StripSpaces("     "; 3)
Fnd_Test_Assert($result_t=""; "an all-space string should come back empty but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_StripSpaces("ab")
Fnd_Test_Assert($result_t="ab"; "text with nothing to strip should be unchanged")

$result_t:=Fnd_Text_StripSpaces("  a    b  "; 1+2+4)
Fnd_Test_Assert($result_t="a b"; "leading, trailing and doubles together should give \"a b\" but gave \""+$result_t+"\"")

//MARK:- Fnd_Text_Trim

$sample_t:=$tab_t+$lf_t+$cr_t+$vt_t+$ff_t+"  ab  "+$ff_t+$vt_t+$cr_t+$lf_t+$tab_t
$result_t:=Fnd_Text_Trim($sample_t)
Fnd_Test_Assert($result_t="ab"; "native whitespace should trim from both ends but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_Trim("a"+$tab_t+$cr_t+"b")
Fnd_Test_Assert($result_t=("a"+$tab_t+$cr_t+"b"); "interior whitespace should remain unchanged")

$result_t:=Fnd_Text_Trim($nbsp_t+"ab"+$nbsp_t)
Fnd_Test_Assert($result_t=($nbsp_t+"ab"+$nbsp_t); "non-breaking space should not be trimmed")

$result_t:=Fnd_Text_Trim(" "+$tab_t+$lf_t+$cr_t+$vt_t+$ff_t)
Fnd_Test_Assert($result_t=""; "an all-whitespace string should trim to empty")

//MARK:- Fnd_Text_Capitalize

$result_t:=Fnd_Text_Capitalize("hello world")
Fnd_Test_Assert($result_t="Hello World"; "should be \"Hello World\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_Capitalize("")
Fnd_Test_Assert($result_t=""; "an empty string should come back empty")

// The separator set is ".,;:/? -_+#" and a double quote.
$result_t:=Fnd_Text_Capitalize("o'brien-smith")
Fnd_Test_Assert($result_t="O'brien-Smith"; "a hyphen should start a new word and an apostrophe should not, but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_Capitalize("mr. jones")
Fnd_Test_Assert($result_t="Mr. Jones"; "should be \"Mr. Jones\" but is \""+$result_t+"\"")

//MARK:- Fnd_Text_PadSpaces

$result_t:=Fnd_Text_PadSpaces("ab"; 5)
Fnd_Test_Assert($result_t="ab   "; "should pad to five characters but gave \""+$result_t+"\" of length "+String(Length($result_t)))

$result_t:=Fnd_Text_PadSpaces("abcdef"; 3)
Fnd_Test_Assert($result_t="abc"; "should truncate to three characters but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_PadSpaces(""; 3)
Fnd_Test_Assert($result_t="   "; "an empty string should become three spaces but gave length "+String(Length($result_t)))

//MARK:- Fnd_Text_FormatNumber

$result_t:=Fnd_Text_FormatNumber("5551234"; "000-0000")
Fnd_Test_Assert($result_t="555-1234"; "should be \"555-1234\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_FormatNumber("555-1234"; "")
Fnd_Test_Assert($result_t="5551234"; "an empty format should strip the punctuation but gave \""+$result_t+"\"")

//MARK:- Fnd_Text_EqualStrings

// Position with * is case and diacritic sensitive, unlike 4D's = operator.
Fnd_Test_Assert(Fnd_Text_EqualStrings("abc"; "abc"); "identical strings should be equal")
Fnd_Test_Assert(Not(Fnd_Text_EqualStrings("abc"; "ABC")); "the comparison should be case sensitive")
Fnd_Test_Assert(Fnd_Text_EqualStrings(""; ""); "two empty strings should be equal")
Fnd_Test_Assert(Not(Fnd_Text_EqualStrings("ab"; "abc")); "different lengths should not be equal")
Fnd_Test_Assert(Not(Fnd_Text_EqualStrings(""; "a")); "empty against non-empty should not be equal")

//MARK:- Fnd_Text_Wrap

$result_t:=Fnd_Text_Wrap("the quick brown fox"; 10)
Fnd_Test_Assert($result_t=("the quick"+$cr_t+"brown fox"); "should wrap at the last space before the limit but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_Wrap("short"; 10)
Fnd_Test_Assert($result_t="short"; "text shorter than the limit should come back unwrapped but gave \""+$result_t+"\"")

// The quirks, pinned before the implementation is touched. Each is behaviour a
//   rewrite could plausibly get wrong.

$result_t:=Fnd_Text_Wrap(""; 10)
Fnd_Test_Assert($result_t=""; "empty text should come back empty but gave \""+$result_t+"\"")

// Exactly the limit, so it fits and no break is added.
$result_t:=Fnd_Text_Wrap("0123456789"; 10)
Fnd_Test_Assert($result_t="0123456789"; "text of exactly the limit should not wrap but gave \""+$result_t+"\"")

// One over, and there is no space to break at, so it breaks hard at the limit.
$result_t:=Fnd_Text_Wrap("01234567890"; 10)
Fnd_Test_Assert($result_t=("0123456789"+$cr_t+"0"); "an unbroken run should break hard at the limit but gave \""+$result_t+"\"")

// A carriage return already in the text ends the line where it stands.
$result_t:=Fnd_Text_Wrap("ab"+$cr_t+"cd"; 10)
Fnd_Test_Assert($result_t=("ab"+$cr_t+"cd"); "an existing line break should be kept but gave \""+$result_t+"\"")

$result_t:=Fnd_Text_Wrap("one two three four"; 8)
Fnd_Test_Assert($result_t=("one two"+$cr_t+"three"+$cr_t+"four"); "should break at the last space within the limit but gave \""+$result_t+"\"")

// A trailing space at the break point is consumed rather than starting the line.
$result_t:=Fnd_Text_Wrap("abcde fghij"; 5)
Fnd_Test_Assert($result_t=("abcde"+$cr_t+"fghij"); "the space at the break should be consumed but gave \""+$result_t+"\"")

// Long enough that the difference between linear and quadratic is the point,
//   and checked by invariants rather than by a hard coded expected string.
$sample_t:="The quick brown fox jumps over the lazy dog. "*40  // 1760 characters
$result_t:=Fnd_Text_Wrap($sample_t; 40)

$lines_c:=Split string($result_t; $cr_t)
$position_i:=0  // reused here as the count of lines that are too long

For each ($old_t; $lines_c)
	
	If (Length($old_t)>40)
		$position_i:=$position_i+1
		
	End if 
	
End for each 

Fnd_Test_Assert($position_i=0; "no wrapped line should exceed 40 characters, and "+String($position_i)+" of "+String($lines_c.length)+" do")

// A break consumes the space it broke at, or nothing when it broke hard, so the
//   wrapped text loses at most one character per break and never gains any.
//   Both implementations agree on this sample at 1755 of 1800, checked by
//   putting the old one back and running this assertion against it.
Fnd_Test_Assert(Length(Replace string($result_t; $cr_t; ""))<=Length($sample_t); "wrapping should never add characters")
Fnd_Test_Assert(Length(Replace string($result_t; $cr_t; ""))>=(Length($sample_t)-$lines_c.length); "wrapping should lose at most one character per break: "+String(Length(Replace string($result_t; $cr_t; "")))+" of "+String(Length($sample_t))+" over "+String($lines_c.length)+" lines")

//MARK:- Fnd_Text_TextToMD5, against the RFC 1321 test vectors

// 4D compares text case insensitively, so these hold whichever case the
//   implementation returns.
$result_t:=Fnd_Text_TextToMD5("")
Fnd_Test_Assert($result_t="d41d8cd98f00b204e9800998ecf8427e"; "MD5 of the empty string should be d41d8cd98f00b204e9800998ecf8427e but is "+$result_t)

$result_t:=Fnd_Text_TextToMD5("a")
Fnd_Test_Assert($result_t="0cc175b9c0f1b6a831c399e269772661"; "MD5 of \"a\" should be 0cc175b9c0f1b6a831c399e269772661 but is "+$result_t)

$result_t:=Fnd_Text_TextToMD5("abc")
Fnd_Test_Assert($result_t="900150983cd24fb0d6963f7d28e17f72"; "MD5 of \"abc\" should be 900150983cd24fb0d6963f7d28e17f72 but is "+$result_t)

$result_t:=Fnd_Text_TextToMD5("message digest")
Fnd_Test_Assert($result_t="f96b697d7cb7938d525a2f31aaf161d0"; "MD5 of \"message digest\" should be f96b697d7cb7938d525a2f31aaf161d0 but is "+$result_t)

$result_t:=Fnd_Text_TextToMD5("abcdefghijklmnopqrstuvwxyz")
Fnd_Test_Assert($result_t="c3fcd3d76192e4007dfb496cca67e13b"; "MD5 of the alphabet should be c3fcd3d76192e4007dfb496cca67e13b but is "+$result_t)

//MARK:- Fnd_Text_TextToMD5, choosing the charset

// The default is ISO-8859-1, which is what the hand written digest did. ASCII is
//   identical under any of these, so the accented sample is what shows a change.
Fnd_Test_Assert(Fnd_Text_MD5Encoding="ISO-8859-1"; "the default charset should be ISO-8859-1 but is "+Fnd_Text_MD5Encoding)

$old_t:=Fnd_Text_TextToMD5($accented_t)
Fnd_Test_Assert($old_t="961f50f6282239d09e48f812c1ca7276"; "the default should still hash as ISO-8859-1 but gave "+$old_t)

$new_t:=Fnd_Text_TextToMD5($accented_t; "UTF-8")
Fnd_Test_Assert($new_t="07117fe4a1ebd544965dc19573183da2"; "an explicit UTF-8 should give 07117fe4a1ebd544965dc19573183da2 but gave "+$new_t)

Fnd_Test_Assert(Not(Fnd_Text_EqualStrings($old_t; $new_t)); "the two charsets should not agree on accented text")

// ASCII is unaffected either way.
Fnd_Test_Assert(Fnd_Text_TextToMD5("abc"; "UTF-8")="900150983cd24fb0d6963f7d28e17f72"; "ASCII should hash the same under UTF-8")

// The setter changes the default for every later call.
Fnd_Test_Assert(Fnd_Text_MD5Encoding("UTF-8")="UTF-8"; "setting the charset should return the new value")
Fnd_Test_Assert(Fnd_Text_TextToMD5($accented_t)="07117fe4a1ebd544965dc19573183da2"; "a later call with no charset should now use UTF-8")
Fnd_Test_Assert(Fnd_Text_TextToMD5($accented_t; "ISO-8859-1")=$old_t; "an explicit charset should still override the default")

Fnd_Text_MD5Encoding("ISO-8859-1")
Fnd_Test_Assert(Fnd_Text_TextToMD5($accented_t)=$old_t; "restoring the default should restore the old digest")

//MARK:- Fnd_Text_TextToBase64, against the RFC 4648 examples

// The encoder used to prefix a carriage return to every result. It no longer
//   does, and these four assertions are what say so.

$result_t:=Fnd_Text_TextToBase64("Man")
Fnd_Test_Assert($result_t="TWFu"; "should be \"TWFu\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_TextToBase64("Ma")
Fnd_Test_Assert($result_t="TWE="; "should be \"TWE=\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_TextToBase64("M")
Fnd_Test_Assert($result_t="TQ=="; "should be \"TQ==\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_TextToBase64("hello world")
Fnd_Test_Assert($result_t="aGVsbG8gd29ybGQ="; "should be \"aGVsbG8gd29ybGQ=\" but is \""+$result_t+"\"")

$result_t:=Fnd_Text_Base64ToText("aGVsbG8gd29ybGQ=")
Fnd_Test_Assert($result_t="hello world"; "should decode to \"hello world\" but gave \""+$result_t+"\"")

$roundTrip_t:=Fnd_Text_Base64ToText(Fnd_Text_TextToBase64("The quick brown fox jumps over the lazy dog."))
Fnd_Test_Assert($roundTrip_t="The quick brown fox jumps over the lazy dog."; "a round trip should return the original but gave \""+$roundTrip_t+"\"")

//MARK:- the blob forms

TEXT TO BLOB("hello world"; $blob_x; Mac text without length)
Fnd_Text_EncodeBase64Blob(->$blob_x)
$result_t:=BLOB to text($blob_x; Mac text without length)
Fnd_Test_Assert($result_t="aGVsbG8gd29ybGQ="; "the blob form should encode to \"aGVsbG8gd29ybGQ=\" but gave \""+$result_t+"\"")

Fnd_Text_DecodeBase64Blob(->$blob_x)
$result_t:=BLOB to text($blob_x; Mac text without length)
Fnd_Test_Assert($result_t="hello world"; "the blob form should decode back to \"hello world\" but gave \""+$result_t+"\"")

$roundTrip_t:=Fnd_Text_Base64ToText(Fnd_Text_TextToBase64($accented_t))
Fnd_Test_Assert($roundTrip_t=$accented_t; "a non-ASCII round trip should return the original but gave \""+$roundTrip_t+"\"")

//MARK:- equivalence: the hand written code against the built-in commands

// This section is the evidence for retiring Fnd_Text_TextToMD5_Calc and the
//   Base64 blob coders. It runs both implementations over the same corpus and
//   requires them to agree, rather than trusting that they should.

// The corpus is chosen for where they could disagree: the empty string, the
//   block boundary at 55, 56 and 64 bytes where MD5 padding changes, characters
//   above 127 where Mac Roman and UTF-8 differ, and the line endings the Base64
//   coder has an option about.

// Note the comparisons go through Fnd_Text_EqualStrings, because 4D's = is case
//   insensitive and Base64 is not. MD5 output is lowercased on both sides
//   first, since hex case carries no meaning.

$corpus_c:=New collection(\
""; \
"a"; \
"abc"; \
"message digest"; \
"abcdefghijklmnopqrstuvwxyz"; \
$accented_t; \
Char(233)+Char(252)+Char(241); \
"line one"+$cr_t+"line two"; \
"a"*55; \
"a"*56; \
"a"*64; \
"a"*1000)

For each ($sample_t; $corpus_c)
	
	// MD5 hashes the characters as single bytes, which is ISO-8859-1, so that is
	//   the blob Generate digest has to be given to match it. Not UTF-8, and not
	//   the Mac Roman the Base64 side of this same module uses.
	CONVERT FROM TEXT($sample_t; "ISO-8859-1"; $blob_x)
	
	$old_t:=Lowercase(Fnd_Text_TextToMD5($sample_t))
	$new_t:=Lowercase(Generate digest($blob_x; MD5 digest))
	Fnd_Test_Assert(Fnd_Text_EqualStrings($old_t; $new_t); "MD5 differs at length "+String(Length($sample_t))+": hand written "+$old_t+", Generate digest "+$new_t)
	
	// Base64 goes through Mac text without length, and the encoder prefixes a
	//   carriage return, so the payload is what is compared.
	TEXT TO BLOB($sample_t; $blob_x; Mac text without length)
	
	// Line breaks default to on, at 76 columns, so they come out before the
	//   payload is compared with the built-in command's unwrapped output.
	$old_t:=Replace string(Fnd_Text_TextToBase64($sample_t); $cr_t; "")
	
	BASE64 ENCODE($blob_x; $new_t)
	Fnd_Test_Assert(Fnd_Text_EqualStrings($old_t; $new_t); "Base64 differs at length "+String(Length($sample_t))+": hand written "+$old_t+", BASE64 ENCODE "+$new_t)
	
	// Base64, decoding back
	$old_t:=Fnd_Text_Base64ToText($new_t)
	Fnd_Test_Assert(Fnd_Text_EqualStrings($old_t; $sample_t); "the hand written decoder did not return the original at length "+String(Length($sample_t)))
	
	BASE64 DECODE($new_t; $blob_x)
	$new_t:=BLOB to text($blob_x; Mac text without length)
	Fnd_Test_Assert(Fnd_Text_EqualStrings($new_t; $sample_t); "BASE64 DECODE did not return the original at length "+String(Length($sample_t)))
	
	// The wrapping, exactly. BASE64 ENCODE returns one unbroken line, so a
	//   carriage return goes in after every complete 76 characters — including
	//   a trailing one when the payload is an exact multiple. Built here rather
	//   than hard coded, so it holds for every sample in the corpus.
	TEXT TO BLOB($sample_t; $blob_x; Mac text without length)
	BASE64 ENCODE($blob_x; $new_t)
	
	$expected_t:=""
	$position_i:=1
	
	While ($position_i<=Length($new_t))
		$expected_t:=$expected_t+Substring($new_t; $position_i; 76)
		
		If (($position_i+75)<=Length($new_t))  // a complete 76 was taken
			$expected_t:=$expected_t+$cr_t
			
		End if 
		
		$position_i:=$position_i+76
		
	End while 
	
	Fnd_Test_Assert(Fnd_Text_EqualStrings(Fnd_Text_TextToBase64($sample_t); $expected_t); "the wrapped encoding differs at length "+String(Length($sample_t))+": got "+String(Length(Fnd_Text_TextToBase64($sample_t)))+" characters, expected "+String(Length($expected_t)))
	
End for each 

//MARK:- Base64 round trips through the module's own pair

// The encoder wraps at 76 characters by default, so anything of any size comes
//   back to the decoder with carriage returns in it. The hand written decoder
//   skipped every byte outside the Base64 alphabet, which is how that worked.
//   Any replacement has to keep doing so.
$sample_t:="The quick brown fox jumps over the lazy dog. "*8  // 352 characters, wrapped when encoded

$result_t:=Fnd_Text_TextToBase64($sample_t)
Fnd_Test_Assert(Position($cr_t; $result_t)>0; "the encoded form of 352 characters should be wrapped, and is not")

$roundTrip_t:=Fnd_Text_Base64ToText($result_t)
Fnd_Test_Assert(Fnd_Text_EqualStrings($roundTrip_t; $sample_t); "wrapped Base64 should decode back to the original, and gave "+String(Length($roundTrip_t))+" characters against "+String(Length($sample_t)))

// Whitespace a caller introduced, rather than the encoder.
$roundTrip_t:=Fnd_Text_Base64ToText("aGVsbG8g"+$cr_t+"d29ybGQ=")
Fnd_Test_Assert($roundTrip_t="hello world"; "a line break inside the encoded text should be ignored but gave \""+$roundTrip_t+"\"")

$roundTrip_t:=Fnd_Text_Base64ToText("aGVsbG8g d29ybGQ=")
Fnd_Test_Assert($roundTrip_t="hello world"; "a space inside the encoded text should be ignored but gave \""+$roundTrip_t+"\"")

//MARK:- the class store route

// A host reaches these as cs.fnd.text; inside the component the namespace does
//   not apply, so it is cs.text. Every function delegates to the method of the
//   same behaviour, and this section is what says the two routes agree.

$text_o:=cs.text.new()

Fnd_Test_Assert($text_o#Null; "cs.text.new() should return an instance")
Fnd_Test_Assert($text_o.info("name")=Fnd_Text_Info("name"); "info should agree with the method")

Fnd_Test_Assert($text_o.capitalize("hello world")=Fnd_Text_Capitalize("hello world"); "capitalize should agree with the method")
Fnd_Test_Assert($text_o.capitalize("hello world")="Hello World"; "capitalize should give \"Hello World\" but gave \""+$text_o.capitalize("hello world")+"\"")

Fnd_Test_Assert($text_o.stripSpaces("  a b  ")="a b"; "stripSpaces with no options should give \"a b\"")
Fnd_Test_Assert($text_o.stripSpaces("  ab  "; 1)="ab  "; "stripSpaces should pass the options through")
Fnd_Test_Assert($text_o.stripSpaces($tab_t+"ab"+$tab_t; 3; $tab_t)="ab"; "stripSpaces should pass the alternative characters through")

Fnd_Test_Assert($text_o.padSpaces("ab"; 5)="ab   "; "padSpaces should agree with the method")
Fnd_Test_Assert($text_o.wrap("the quick brown fox"; 10)=("the quick"+$cr_t+"brown fox"); "wrap should agree with the method")
Fnd_Test_Assert($text_o.formatNumber("5551234"; "000-0000")="555-1234"; "formatNumber should agree with the method")

Fnd_Test_Assert($text_o.equalStrings("abc"; "abc"); "equalStrings should agree with the method")
Fnd_Test_Assert(Not($text_o.equalStrings("abc"; "ABC")); "equalStrings should still be case sensitive through the class")

Fnd_Test_Assert($text_o.toMD5("abc")="900150983cd24fb0d6963f7d28e17f72"; "toMD5 should agree with the method")
Fnd_Test_Assert($text_o.toMD5($accented_t; "UTF-8")="07117fe4a1ebd544965dc19573183da2"; "toMD5 should pass the charset through")
Fnd_Test_Assert($text_o.md5Encoding()="ISO-8859-1"; "md5Encoding should read the current default")

Fnd_Test_Assert($text_o.toBase64("Man")="TWFu"; "toBase64 should agree with the method")
Fnd_Test_Assert($text_o.fromBase64("TWFu")="Man"; "fromBase64 should agree with the method")

TEXT TO BLOB("hello world"; $blob_x; Mac text without length)
$blob_x:=$text_o.encodeBase64($blob_x)
Fnd_Test_Assert(BLOB to text($blob_x; Mac text without length)="aGVsbG8gd29ybGQ="; "encodeBase64 should take and return a blob")

$blob_x:=$text_o.decodeBase64($blob_x)
Fnd_Test_Assert(BLOB to text($blob_x; Mac text without length)="hello world"; "decodeBase64 should round trip")

// The exclude list round trips as a collection rather than an array pointer.
$words_c:=$text_o.capitalizeExclude()
Fnd_Test_Assert($words_c.length>0; "capitalizeExclude should return the list in force")

//MARK:- done

Fnd_Test_End
