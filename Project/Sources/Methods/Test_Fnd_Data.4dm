//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Data

// Unit tests for the Fnd_Data module — every public method, in one place.
// Run from the IDE, or headlessly through Fnd_FCS_TestRunner.

// Sections, in the order below:
//   module state    Fnd_Data_Init, Fnd_Data_Info
//   bypass          Fnd_Data_FormatBypassKey, Fnd_Data_FormatBypass
//   Fnd_Data_FormatPhone
//   Fnd_Data_FormatPostalCode
//   Fnd_Data_FormatText
//   Fnd_Data_FormatWebURL
//   Fnd_Data_EmailAddressError
//   Fnd_Data_ParseName

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-13
// ----------------------------------------------------

var $result_t; $first_t; $last_t; $initial_t; $why_t; $title_t : Text
var $savedKey_i; $error_i : Integer
var $name_o : Object

Fnd_Data_Init

//MARK:- module state

Fnd_Test_Assert(Storage.Fnd.Data#Null; "Fnd_Data_Init should create Storage.Fnd.Data")
Fnd_Test_Assert(Fnd.Data#Null; "Fnd_Data_Init should create Fnd.Data for this process")
// Numbers in an object are stored as reals, whatever was assigned.
Fnd_Test_Assert(Value type(Fnd.Data.formatError)=Is real; "Fnd.Data.formatError should be a number but its type is "+String(Value type(Fnd.Data.formatError)))
Fnd_Test_Assert(Storage.Fnd.Data.nameTitles#Null; "the name titles collection should exist")
Fnd_Test_Assert(Storage.Fnd.Data.nameTitles.length>0; "the name titles should have loaded but the collection is empty")

// Initialized is written last, so it standing for a complete object is the
//   whole point of it. Assert the invariant, not just the flag.
Fnd_Test_Assert(Bool(Storage.Fnd.Data.Initialized); "Storage.Fnd.Data.Initialized should be True once Init has run")
Fnd_Test_Assert(Not(Bool(Storage.Fnd.Data.Initialized)) | (Storage.Fnd.Data.nameTitles.length>0); "Initialized should never be True while the titles are still empty")

$result_t:=Fnd_Data_Info("version")
Fnd_Test_Assert($result_t="6.0"; "the version should be \"6.0\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_Info("name")
Fnd_Test_Assert($result_t="Foundation Data Entry"; "the name should be \"Foundation Data Entry\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should say so but gave \""+$result_t+"\"")

//MARK:- the bypass key

// It reads live keyboard state, so it is disabled for the rest of this method.
//   Otherwise a held down Option key would turn every assertion below into a
//   no-op that still passed.
$savedKey_i:=Fnd_Data_FormatBypassKey

Fnd_Test_Assert(Fnd_Data_FormatBypassKey(Shift key mask)=Shift key mask; "setting the bypass key should return the new value")
Fnd_Test_Assert(Fnd_Data_FormatBypassKey=Shift key mask; "reading it back should give the value just set")
Fnd_Test_Assert(Storage.Fnd.Data.bypassKey=Shift key mask; "the key should be held in Storage.Fnd.Data.bypassKey")

// 1 means always bypass, whatever the keyboard is doing.
Fnd_Data_FormatBypassKey(1)
Fnd_Test_Assert(Fnd_Data_FormatBypass; "a bypass key of 1 should always bypass")

$result_t:=Fnd_Data_FormatText("  john   smith ")
Fnd_Test_Assert($result_t="  john   smith "; "a bypassed call should return the text untouched but gave \""+$result_t+"\"")

Fnd_Data_FormatBypassKey(0)
Fnd_Test_Assert(Not(Fnd_Data_FormatBypass); "a bypass key of 0 should disable bypassing")

//MARK:- Fnd_Data_FormatPhone, US, the default with no second parameter

$result_t:=Fnd_Data_FormatPhone("5551234567")
Fnd_Test_Assert($result_t="555-123-4567"; "should be \"555-123-4567\" but is \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Data_FormatError=0; "ten digits should not set an error")

$result_t:=Fnd_Data_FormatPhone("5551234")
Fnd_Test_Assert($result_t="555-1234"; "seven digits should be \"555-1234\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("555-123-4567")
Fnd_Test_Assert($result_t="555-123-4567"; "an already formatted number should survive but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("123")
Fnd_Test_Assert($result_t="123"; "an unformattable number should be unchanged but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Data_FormatError=1; "an unformattable number should set the error to 1")

$result_t:=Fnd_Data_FormatPhone("")
Fnd_Test_Assert($result_t=""; "an empty string should come back empty")
Fnd_Test_Assert(Fnd_Data_FormatError=0; "an empty string is not an error")

// The Longint second parameter was the style, which was never implemented.
//   Calls passing one must keep working.
$result_t:=Fnd_Data_FormatPhone("5551234567"; 1)
Fnd_Test_Assert($result_t="555-123-4567"; "a legacy style parameter should still give US formatting but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("5551234567"; New object("country"; "ZZ"))
Fnd_Test_Assert($result_t="555-123-4567"; "an unknown country should fall back to US but gave \""+$result_t+"\"")

// The format is a 4D number format, so it needs a placeholder per digit.
$result_t:=Fnd_Data_FormatPhone("5551234"; New object("format"; "000 0000"))
Fnd_Test_Assert($result_t="555 1234"; "an explicit format should give \"555 1234\" but gave \""+$result_t+"\"")

//MARK:- Fnd_Data_FormatPhone, Australian

$result_t:=Fnd_Data_FormatPhone("0412345678"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="(0412) 345 678"; "an AU mobile should be \"(0412) 345 678\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("0298765432"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="(02) 9876 5432"; "an AU landline should be \"(02) 9876 5432\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("(02) 9876 5432"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="(02) 9876 5432"; "an already formatted AU number should survive but gave \""+$result_t+"\"")

// Nine digits means the leading zero was lost upstream, so it goes back.
$result_t:=Fnd_Data_FormatPhone("412345678"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="(0412) 345 678"; "nine digits should regain the leading zero but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("98765432"; New object("country"; "AU"; "areaCode"; "02"))
Fnd_Test_Assert($result_t="(02) 9876 5432"; "eight digits plus an area code should be \"(02) 9876 5432\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPhone("98765432"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="98765432"; "eight digits with no area code should be unchanged but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Data_FormatError=1; "eight digits with no area code should set the error to 1")

$result_t:=Fnd_Data_FormatPhone("123"; New object("country"; "AU"))
Fnd_Test_Assert(Fnd_Data_FormatError=1; "a short AU number should set the error to 1")

//MARK:- Fnd_Data_FormatPostalCode

$result_t:=Fnd_Data_FormatPostalCode("12345")
Fnd_Test_Assert($result_t="12345"; "should be \"12345\" but is \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Data_FormatError=0; "a five digit ZIP should not set an error")

$result_t:=Fnd_Data_FormatPostalCode("123456789")
Fnd_Test_Assert($result_t="12345-6789"; "nine digits should be \"12345-6789\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("12345-6789")
Fnd_Test_Assert($result_t="12345-6789"; "an already formatted ZIP+4 should survive but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("(12345)")
Fnd_Test_Assert($result_t="12345"; "punctuation should be removed but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("k1a0b1")
Fnd_Test_Assert($result_t="K1A 0B1"; "should be \"K1A 0B1\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("K1A 0B1")
Fnd_Test_Assert($result_t="K1A 0B1"; "an already formatted postal code should survive but gave \""+$result_t+"\"")

// The letter test used to read (c>="a") | (c<="z"), true of every character, so
//   six digits came back formatted as though they were Canadian.
$result_t:=Fnd_Data_FormatPostalCode("123456")
Fnd_Test_Assert($result_t="123456"; "six digits should be unchanged but gave \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Data_FormatError=1; "six digits should set the error to 1")

$result_t:=Fnd_Data_FormatPostalCode("")
Fnd_Test_Assert($result_t=""; "an empty string should come back empty")
Fnd_Test_Assert(Fnd_Data_FormatError=0; "an empty string is not an error")

$result_t:=Fnd_Data_FormatPostalCode("ABCDEFGHI")
Fnd_Test_Assert(Fnd_Data_FormatError=1; "nine letters should set the error to 1")

$result_t:=Fnd_Data_FormatPostalCode("12345"; 1)
Fnd_Test_Assert($result_t="12345"; "a legacy style parameter should still work but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("3000"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="3000"; "an AU postcode should be \"3000\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("0800"; New object("country"; "AU"))
Fnd_Test_Assert($result_t="0800"; "an AU postcode should keep its leading zero but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("300"; New object("country"; "AU"))
Fnd_Test_Assert(Fnd_Data_FormatError=1; "three digits should not pass as an AU postcode")

$result_t:=Fnd_Data_FormatPostalCode("k1a0b1"; New object("country"; "CA"))
Fnd_Test_Assert($result_t="K1A 0B1"; "an explicit CA should give \"K1A 0B1\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatPostalCode("12345"; New object("country"; "CA"))
Fnd_Test_Assert(Fnd_Data_FormatError=1; "a ZIP code should not pass as Canadian when CA is named")

$result_t:=Fnd_Data_FormatPostalCode("k1a0b1"; New object("country"; "US"))
Fnd_Test_Assert(Fnd_Data_FormatError=1; "a postal code should not pass as a ZIP when US is named")

//MARK:- Fnd_Data_FormatText

$result_t:=Fnd_Data_FormatText("  john   smith ")
Fnd_Test_Assert($result_t="John Smith"; "should be \"John Smith\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatText("")
Fnd_Test_Assert($result_t=""; "an empty string should come back empty")

$result_t:=Fnd_Data_FormatText("john smith"; New object("case"; "upper"))
Fnd_Test_Assert($result_t="JOHN SMITH"; "upper should give \"JOHN SMITH\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatText("Me@Here.COM"; New object("case"; "lower"))
Fnd_Test_Assert($result_t="me@here.com"; "lower should give \"me@here.com\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatText("MacDonald"; New object("case"; "none"))
Fnd_Test_Assert($result_t="MacDonald"; "none should leave the capitals alone but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatText("  a  b  "; New object("case"; "none"; "stripSpaces"; False))
Fnd_Test_Assert($result_t="  a  b  "; "stripSpaces false should leave the spaces but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatText("john"; New object("case"; "sideways"))
Fnd_Test_Assert(Fnd_Data_FormatError=1; "an unknown case should set the error to 1")

//MARK:- Fnd_Data_FormatWebURL

$result_t:=Fnd_Data_FormatWebURL("example.com")
Fnd_Test_Assert($result_t="https://example.com/"; "a bare domain should become \"https://example.com/\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("www.example.com")
Fnd_Test_Assert($result_t="https://www.example.com/"; "should be \"https://www.example.com/\" but is \""+$result_t+"\"")

// No period at all, so it is treated as a bare domain name.
$result_t:=Fnd_Data_FormatWebURL("example")
Fnd_Test_Assert($result_t="https://www.example.com/"; "a bare name should become \"https://www.example.com/\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("ftp.example.com")
Fnd_Test_Assert($result_t="ftp://ftp.example.com"; "should be \"ftp://ftp.example.com\" but is \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL(" www.example.com ")
Fnd_Test_Assert($result_t="https://www.example.com/"; "spaces should be removed but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("")
Fnd_Test_Assert($result_t=""; "an empty string should come back empty")

//MARK:- Fnd_Data_FormatWebURL, schemes

// A URL that already names its scheme keeps it, whatever the default is.
$result_t:=Fnd_Data_FormatWebURL("http://example.com/page.html")
Fnd_Test_Assert($result_t="http://example.com/page.html"; "an http URL with a page should survive but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("https://example.com/page.html")
Fnd_Test_Assert($result_t="https://example.com/page.html"; "an https URL with a page should survive but gave \""+$result_t+"\"")

// The trailing slash used to be added only to http, because "http://@" does not
//   match an https URL. Both are normalized now.
$result_t:=Fnd_Data_FormatWebURL("https://example.com")
Fnd_Test_Assert($result_t="https://example.com/"; "an https domain should gain a trailing slash but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("http://example.com")
Fnd_Test_Assert($result_t="http://example.com/"; "an http domain should gain a trailing slash but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("example.com"; New object("scheme"; "http"))
Fnd_Test_Assert($result_t="http://example.com/"; "an explicit http scheme should give \"http://example.com/\" but gave \""+$result_t+"\"")

$result_t:=Fnd_Data_FormatWebURL("example.com"; New object("scheme"; "https"))
Fnd_Test_Assert($result_t="https://example.com/"; "an explicit https scheme should give \"https://example.com/\" but gave \""+$result_t+"\"")

//MARK:- Fnd_Data_EmailAddressError

Fnd_Test_Assert(Fnd_Data_EmailAddressError("john@example.com")=0; "a valid address should return 0")
Fnd_Test_Assert(Fnd_Data_EmailAddressError("")=0; "an empty address is not an error")
Fnd_Test_Assert(Fnd_Data_EmailAddressError("<john@example.com>")=0; "an address in angle brackets should be read from inside them")
Fnd_Test_Assert(Fnd_Data_EmailAddressError("john")=1; "an address with no @ should return 1")
Fnd_Test_Assert(Fnd_Data_EmailAddressError("john@example")=1; "a domain with no period should return 1")
Fnd_Test_Assert(Fnd_Data_EmailAddressError("@example.com")=1; "an address with no mailbox should return 1")
Fnd_Test_Assert(Fnd_Data_EmailAddressError("john..smith@example.com")=1; "two periods together should return 1")

// The description has always been worked out and thrown away. It is now
//   available through the second parameter.
$error_i:=Fnd_Data_EmailAddressError("john smith@example.com"; ->$why_t)
Fnd_Test_Assert($error_i=1; "a space in the address should return 1")
Fnd_Test_Assert($why_t="There is a space in the address."; "the description should name the space but is \""+$why_t+"\"")

$error_i:=Fnd_Data_EmailAddressError("john"; ->$why_t)
Fnd_Test_Assert($why_t="The address is missing the @ sign."; "the description should name the missing @ but is \""+$why_t+"\"")

$error_i:=Fnd_Data_EmailAddressError("john@example"; ->$why_t)
Fnd_Test_Assert($why_t="A period is required in the domain."; "the description should ask for a period but is \""+$why_t+"\"")

$error_i:=Fnd_Data_EmailAddressError("john@example.com"; ->$why_t)
Fnd_Test_Assert($why_t=""; "a valid address should leave the description empty but gave \""+$why_t+"\"")

//MARK:- Fnd_Data_ParseName

$name_o:=Fnd_Data_ParseName("John Smith")
Fnd_Test_Assert($name_o.first="John"; "first should be \"John\" but is \""+$name_o.first+"\"")
Fnd_Test_Assert($name_o.last="Smith"; "last should be \"Smith\" but is \""+$name_o.last+"\"")
Fnd_Test_Assert($name_o.middleInitial=""; "there is no middle initial but got \""+$name_o.middleInitial+"\"")

$name_o:=Fnd_Data_ParseName("John Q. Smith")
Fnd_Test_Assert($name_o.first="John"; "first should be \"John\" but is \""+$name_o.first+"\"")
Fnd_Test_Assert($name_o.last="Smith"; "last should be \"Smith\" but is \""+$name_o.last+"\"")
Fnd_Test_Assert($name_o.middleInitial="Q"; "the middle initial should be \"Q\" but is \""+$name_o.middleInitial+"\"")

// The titles are localized, so take one from the list that actually loaded
//   rather than assuming the English set.
$title_t:=Fnd_Text_StripSpaces(Storage.Fnd.Data.nameTitles[0]; 1+2)
$name_o:=Fnd_Data_ParseName($title_t+" John Smith")
Fnd_Test_Assert($name_o.first="John"; "the title \""+$title_t+"\" should have been dropped, leaving \"John\", but first is \""+$name_o.first+"\"")
Fnd_Test_Assert($name_o.last="Smith"; "last should be \"Smith\" but is \""+$name_o.last+"\"")

// The pointer form is the original one and has to keep working.
$first_t:=""
$last_t:=""
$initial_t:=""
Fnd_Data_ParseName("John Q. Smith"; ->$first_t; ->$last_t; ->$initial_t)
Fnd_Test_Assert($first_t="John"; "the first name pointer should get \"John\" but got \""+$first_t+"\"")
Fnd_Test_Assert($last_t="Smith"; "the last name pointer should get \"Smith\" but got \""+$last_t+"\"")
Fnd_Test_Assert($initial_t="Q"; "the middle initial pointer should get \"Q\" but got \""+$initial_t+"\"")

// One pointer only, which used to be the only guarded case.
$first_t:=""
Fnd_Data_ParseName("John Smith"; ->$first_t)
Fnd_Test_Assert($first_t="John"; "one pointer should still be filled but got \""+$first_t+"\"")

// A single word has no space to split on. This is long standing behaviour,
//   recorded here rather than changed.
$name_o:=Fnd_Data_ParseName("Cher")
Fnd_Test_Assert($name_o.first=""; "a single word leaves the first name empty but gave \""+$name_o.first+"\"")
Fnd_Test_Assert($name_o.last="Cher"; "a single word becomes the last name but gave \""+$name_o.last+"\"")

$name_o:=Fnd_Data_ParseName("")
Fnd_Test_Assert($name_o#Null; "an empty name should still return an object")
Fnd_Test_Assert($name_o.first=""; "an empty name gives an empty first name")

//MARK:- done

Fnd_Data_FormatBypassKey($savedKey_i)
Fnd_Test_End
