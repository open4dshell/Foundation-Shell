//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Pref

// Unit tests for the Fnd_Pref module — every method that can be driven without
// a form, in one place. Run from the IDE, or headlessly through
// Fnd_FCS_TestRunner.

// Written before the module is touched, so it pins what the code does today,
// defects included. Where an assertion pins something that is wrong rather than
// merely surprising, the comment above it says so.

// Every preference this method writes is named "Test_Fnd_Pref …" so it can be
// told from a real one, and the five interprocess arrays and the preferences
// file are both put back at the end.

// Fnd_Pref_Display, Fnd_Pref_Alert and Fnd_Pref_GetProcessWindowRef need a
// window or a dialog and are not driven here. Neither is Fnd_Pref_CreateTable,
// which opens a process, nor Fnd_Pref_ErrorHandler, which is reached through
// the file round trip rather than called.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

var $result_t; $path_t; $name_t; $originalUser_t; $prefsText_t : Text
var $legacyPath_t; $legacyText_t : Text
var $docRef_time : Time
var $encoded_t; $decoded_t; $source_t; $roundTrip_t : Text
var $result_b; $prefsFileExisted_b : Boolean
var $result_i; $element_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $localCount_i : Integer
var $result_r : Real
var $result_o; $default_o; $contents_o; $entry_o : Object
var $legacyFileExisted_b : Boolean
var $snapshot_o : Object
var $namespace_c; $owners_c; $rows_c : Collection
var $result_v : Variant
var $entity_e : cs.Fnd_PrefEntity
var $pref_o : cs.pref
var $selection_es : cs.Fnd_PrefSelection
var $storedInteger_i : Integer
var $storedReal_r : Real
var $storedBoolean_b : Boolean

Fnd_Pref_Init

//MARK:- module state

$result_t:=Fnd_Pref_Info("version")
Fnd_Test_Assert($result_t="6.0"; "the version should be \"6.0\" but is \""+$result_t+"\"")

$result_t:=Fnd_Pref_Info("name")
Fnd_Test_Assert($result_t="Foundation Preferences"; "the name should be \"Foundation Preferences\" but is \""+$result_t+"\"")

$result_t:=Fnd_Pref_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should say so but gave \""+$result_t+"\"")

//MARK:- Fnd_Pref_Path

$path_t:=Fnd_Pref_Path

Fnd_Test_Assert($path_t#""; "the path should not be empty")
Fnd_Test_Assert(Position(Fnd_Gen_GetDatabaseInfo("DatabaseName"); $path_t)>0; "the path should carry the database name but is \""+$path_t+"\"")
Fnd_Test_Assert(Position(Fnd_Gen_GetDatabaseInfo("PrefsFolder"); $path_t)=1; "the path should start at the preferences folder but is \""+$path_t+"\"")

// One name on both platforms. The two extensions existed to conform to each
//   platform's norm for a property list; JSON has one norm.
Fnd_Test_Assert(Substring($path_t; Length($path_t)-4)=".json"; "the file should end .json but the path is \""+$path_t+"\"")

// The legacy path is the pair the old writer used, and is still platform split
//   because that is what is on disk to be read.
$legacyPath_t:=Fnd_Pref_LegacyPath

Fnd_Test_Assert($legacyPath_t#$path_t; "the legacy path should not be the current one")

If (Is Windows)
	Fnd_Test_Assert(Substring($legacyPath_t; Length($legacyPath_t)-3)=".xml"; "on Windows the legacy file should end .xml but is \""+$legacyPath_t+"\"")
	
Else 
	Fnd_Test_Assert(Substring($legacyPath_t; Length($legacyPath_t)-5)=".plist"; "on macOS the legacy file should end .plist but is \""+$legacyPath_t+"\"")
	
End if 

//MARK:- Fnd_Pref_UserName

// Driven before anything is stored, because setting the name reloads the
//   preferences and that empties the arrays.
$originalUser_t:=Fnd_Pref_UserName

Fnd_Test_Assert($originalUser_t#""; "the user name should not be empty")

$result_t:=Fnd_Pref_UserName("Test_Fnd_Pref User")
Fnd_Test_Assert($result_t="Test_Fnd_Pref User"; "setting the user name should return it but gave \""+$result_t+"\"")

$result_t:=Fnd_Pref_UserName
Fnd_Test_Assert($result_t="Test_Fnd_Pref User"; "the user name should still be the one just set but is \""+$result_t+"\"")

$result_t:=Fnd_Pref_UserName($originalUser_t)
Fnd_Test_Assert($result_t=$originalUser_t; "the user name should be restorable but gave \""+$result_t+"\"")

//MARK:- the state this method disturbs

// Snapshot after the user name work, since that reloads, and before anything
//   is written.
$prefsFileExisted_b:=(Test path name($path_t)=Is a document)
$prefsText_t:=""

If ($prefsFileExisted_b)
	$prefsText_t:=Document to text($path_t)
End if 

// A plain deep copy of the whole store, which is one line where the five
//   parallel arrays needed a loop.
$snapshot_o:=OB Copy(Storage.Fnd.Pref.preferences)

//MARK:- Fnd_Pref_SetText and Fnd_Pref_GetText

Fnd_Pref_SetText("Test_Fnd_Pref text"; "a value")
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref text")
Fnd_Test_Assert($result_t="a value"; "text should round trip but gave \""+$result_t+"\"")

// Overwriting replaces rather than adding a second entry.
Fnd_Pref_SetText("Test_Fnd_Pref text"; "another value")
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref text")
Fnd_Test_Assert($result_t="another value"; "text should be replaceable but gave \""+$result_t+"\"")

// An absent name with no default is empty, and nothing is stored.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref absent")
Fnd_Test_Assert($result_t=""; "an absent preference with no default should be empty but gave \""+$result_t+"\"")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref absent"]=Null; "reading an absent preference with no default should not store one")

// An absent name WITH a default returns it and writes it, so the second read
//   finds a stored preference rather than the default again.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref defaulted"; "the default")
Fnd_Test_Assert($result_t="the default"; "the default should be returned but gave \""+$result_t+"\"")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref defaulted"]#Null; "the default should have been stored")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref defaulted")
Fnd_Test_Assert($result_t="the default"; "the stored default should be read back but gave \""+$result_t+"\"")

// An empty value is a value, not an absence.
Fnd_Pref_SetText("Test_Fnd_Pref empty"; "")
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref empty"; "not this")
Fnd_Test_Assert($result_t=""; "a stored empty string should win over the default but gave \""+$result_t+"\"")

// A preference with no name is dropped by Fnd_Pref_SetValue rather than stored.
Fnd_Pref_SetText(""; "nowhere")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences[""]=Null; "a preference with no name should not be stored")

//MARK:- Fnd_Pref_SetBoolean and Fnd_Pref_GetBoolean

Fnd_Pref_SetBoolean("Test_Fnd_Pref true"; True)
$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref true")
Fnd_Test_Assert($result_b; "True should round trip")

Fnd_Pref_SetBoolean("Test_Fnd_Pref false"; False)
$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref false"; True)
Fnd_Test_Assert(Not($result_b); "a stored False should win over a True default")

$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref absent boolean")
Fnd_Test_Assert(Not($result_b); "an absent boolean with no default should be False")

$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref defaulted boolean"; True)
Fnd_Test_Assert($result_b; "the boolean default should be returned")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref defaulted boolean"]#Null; "the boolean default should have been stored")

// Booleans are held as the text "true" and "false".
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref true"]
Fnd_Test_Assert(String($entry_o.value)="true"; "True should be stored as \"true\" but is \""+String($entry_o.value)+"\"")

$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref false"]
Fnd_Test_Assert(String($entry_o.value)="false"; "False should be stored as \"false\" but is \""+String($entry_o.value)+"\"")

//MARK:- Fnd_Pref_SetLongInt and Fnd_Pref_GetLongInt

Fnd_Pref_SetLongInt("Test_Fnd_Pref longint"; 42)
$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref longint")
Fnd_Test_Assert($result_i=42; "a long integer should round trip but gave "+String($result_i))

Fnd_Pref_SetLongInt("Test_Fnd_Pref negative"; -17)
$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref negative")
Fnd_Test_Assert($result_i=-17; "a negative long integer should round trip but gave "+String($result_i))

Fnd_Pref_SetLongInt("Test_Fnd_Pref zero"; 0)
$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref zero"; 99)
Fnd_Test_Assert($result_i=0; "a stored zero should win over the default but gave "+String($result_i))

$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref absent longint")
Fnd_Test_Assert($result_i=0; "an absent long integer with no default should be 0 but gave "+String($result_i))

//MARK:- Fnd_Pref_SetReal and Fnd_Pref_GetReal

Fnd_Pref_SetReal("Test_Fnd_Pref real"; 3.25)
$result_r:=Fnd_Pref_GetReal("Test_Fnd_Pref real")
Fnd_Test_Assert($result_r=3.25; "a real should round trip but gave "+String($result_r))

Fnd_Pref_SetReal("Test_Fnd_Pref negative real"; -0.5)
$result_r:=Fnd_Pref_GetReal("Test_Fnd_Pref negative real")
Fnd_Test_Assert($result_r=-0.5; "a negative real should round trip but gave "+String($result_r))

$result_r:=Fnd_Pref_GetReal("Test_Fnd_Pref absent real"; 1.5)
Fnd_Test_Assert($result_r=1.5; "the real default should be returned but gave "+String($result_r))

// Reals go through String and Num, so the stored form is the machine's own
//   decimal separator rather than a fixed one.
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref real"]
Fnd_Test_Assert(Num(String($entry_o.value))=3.25; "the stored real should read back as 3.25 but is \""+String($entry_o.value)+"\"")

//MARK:- Fnd_Pref_SetObject and Fnd_Pref_GetObject

Fnd_Pref_SetObject("Test_Fnd_Pref object"; {name: "a name"; count: 5; nested: {deep: True}})
$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref object")
Fnd_Test_Assert($result_o.name="a name"; "an object property should round trip but gave \""+String($result_o.name)+"\"")
Fnd_Test_Assert($result_o.count=5; "a numeric object property should round trip but gave "+String($result_o.count))
Fnd_Test_Assert($result_o.nested.deep; "a nested object property should round trip")

// Objects are held as pretty printed JSON, so the stored text carries line
//   endings. That is what has to survive whatever the file format is.
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref object"]
Fnd_Test_Assert(Position("\n"; String($entry_o.value))>0; "the stored object should be pretty printed")

$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref absent object")
Fnd_Test_Assert($result_o#Null; "an absent object should give an object rather than Null")
Fnd_Test_Assert(OB Keys($result_o).length=0; "an absent object with no default should be empty")

$default_o:={supplied: True}
$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref absent object"; $default_o)
Fnd_Test_Assert($result_o.supplied; "the object default should be returned")

// And stores it, as the other four getters do. Until 2026-08-14 this one did
//   not: the branch was commented out rather than absent, so an object default
//   was returned and forgotten.
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref absent object"]#Null; "the object default should have been stored")

$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref absent object")
Fnd_Test_Assert($result_o.supplied; "so the second read gives the stored default rather than an empty object")

// The default is copied on the way in, so changing the caller's object
//   afterwards does not reach into what was stored.
$default_o.supplied:=False
$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref absent object")
Fnd_Test_Assert($result_o.supplied; "the stored copy is independent of the caller's object")

// A default handed to a name that already holds something is ignored, stored
//   value winning, as everywhere else.
$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref absent object"; {supplied: False})
Fnd_Test_Assert($result_o.supplied; "a stored object should win over the default")

//MARK:- reading a preference as the wrong type

// Every getter tests the stored type and, when it does not match, leaves the
//   caller's default in place. It does not convert, and it does not fall
//   through to the shared preferences.
$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref text"; True)
Fnd_Test_Assert($result_b; "text read as a boolean should give the default")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref true"; "fallback")
Fnd_Test_Assert($result_t="fallback"; "a boolean read as text should give the default but gave \""+$result_t+"\"")

$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref real"; 7)
Fnd_Test_Assert($result_i=7; "a real read as a long integer should give the default but gave "+String($result_i))

$result_r:=Fnd_Pref_GetReal("Test_Fnd_Pref longint"; 2.5)
Fnd_Test_Assert($result_r=2.5; "a long integer read as a real should give the default but gave "+String($result_r))

$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref text")
Fnd_Test_Assert(OB Keys($result_o).length=0; "text read as an object should give an empty object")

// And the mismatch does not overwrite what is stored.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref true")
Fnd_Test_Assert($result_t=""; "a mismatched read should not have replaced the stored value")

$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref true")
Fnd_Test_Assert($result_b; "the boolean should still be True after being read as text")

//MARK:- Fnd_Pref_SetWindow and Fnd_Pref_GetWindow

// Only the five parameter form is driven. The others read the frontmost window
//   of the current process, which a headless run does not have.
Fnd_Pref_SetWindow("Test_Fnd_Pref window"; 10; 20; 310; 220)

$left_i:=0
$top_i:=0
$right_i:=0
$bottom_i:=0
Fnd_Pref_GetWindow("Test_Fnd_Pref window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

Fnd_Test_Assert($left_i=10; "the saved left should come back but gave "+String($left_i))
Fnd_Test_Assert($top_i=20; "the saved top should come back but gave "+String($top_i))
Fnd_Test_Assert($right_i=310; "the saved right should come back but gave "+String($right_i))
Fnd_Test_Assert($bottom_i=220; "the saved bottom should come back but gave "+String($bottom_i))

// A window is stored under its own type, -1, and as one comma separated string.
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref window"]
Fnd_Test_Assert(Num($entry_o.type)=-1; "a window should be stored under type -1 but is "+String(Num($entry_o.type)))
Fnd_Test_Assert(String($entry_o.value)="10, 20, 310, 220"; "a window should be stored comma separated but is \""+String($entry_o.value)+"\"")

// Four coordinates is the whole test, so a window saved at the origin comes
//   back rather than being taken for an empty value.
Fnd_Pref_SetWindow("Test_Fnd_Pref origin window"; 0; 0; 0; 0)

$left_i:=-1
$top_i:=-1
$right_i:=-1
$bottom_i:=-1
Fnd_Pref_GetWindow("Test_Fnd_Pref origin window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

Fnd_Test_Assert($left_i=0; "an all zero window should be restored but gave "+String($left_i))
Fnd_Test_Assert($bottom_i=0; "including its bottom, which gave "+String($bottom_i))

// A window entirely on a monitor left of and above the main one is all
//   negative. Until 2026-08-14 the reader wanted one coordinate above zero and
//   silently dropped this, so the window reopened at the default position.
Fnd_Pref_SetWindow("Test_Fnd_Pref offscreen window"; -900; -100; -600; -50)

$left_i:=-1
$top_i:=-1
$right_i:=-1
$bottom_i:=-1
Fnd_Pref_GetWindow("Test_Fnd_Pref offscreen window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)

Fnd_Test_Assert($left_i=-900; "a window left of the main screen should be restored but gave "+String($left_i))
Fnd_Test_Assert($top_i=-100; "and its top, which gave "+String($top_i))
Fnd_Test_Assert($right_i=-600; "and its right, which gave "+String($right_i))
Fnd_Test_Assert($bottom_i=-50; "and its bottom, which gave "+String($bottom_i))

// A value that does not split into four parts is refused, which is what the
//   sign test was really guarding against.
Fnd_Pref_SetValue("Test_Fnd_Pref broken window"; -1; "10, 20"; Fnd_Pref_Local)

$left_i:=-1
Fnd_Pref_GetWindow("Test_Fnd_Pref broken window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert($left_i=-1; "a window value with two parts should be refused but gave "+String($left_i))

// Put a whole one back before the file is written: Fnd_Pref_SaveLocalPrefs
//   parses a type -1 value by hand and a short one takes Substring negative.
Fnd_Pref_SetWindow("Test_Fnd_Pref broken window"; 1; 2; 3; 4)

// A window read as text gives the default, since -1 is not Is text.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref window"; "fallback")
Fnd_Test_Assert($result_t="fallback"; "a window read as text should give the default but gave \""+$result_t+"\"")

// Reading a window from a name that holds something else does nothing.
$left_i:=-1
Fnd_Pref_GetWindow("Test_Fnd_Pref text"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert($left_i=-1; "reading a text preference as a window should leave the caller alone but gave "+String($left_i))

//MARK:- Fnd_Pref_XmlEncode and Fnd_Pref_XmlDecode

$encoded_t:=Fnd_Pref_XmlEncode("plain")
Fnd_Test_Assert($encoded_t="plain"; "text with nothing reserved should be unchanged but gave \""+$encoded_t+"\"")

$encoded_t:=Fnd_Pref_XmlEncode("")
Fnd_Test_Assert($encoded_t=""; "the empty string should encode to itself")

$encoded_t:=Fnd_Pref_XmlEncode("<tag>")
Fnd_Test_Assert($encoded_t="&lt;tag&gt;"; "angle brackets should be escaped but gave \""+$encoded_t+"\"")

$encoded_t:=Fnd_Pref_XmlEncode("a & b")
Fnd_Test_Assert($encoded_t="a &amp; b"; "the ampersand should be escaped but gave \""+$encoded_t+"\"")

$encoded_t:=Fnd_Pref_XmlEncode(Char(Double quote)+Char(Quote))
Fnd_Test_Assert($encoded_t="&quot;&apos;"; "both quotes should be escaped but gave \""+$encoded_t+"\"")

// The ampersand is encoded first and decoded last, so an already escaped
//   sequence survives the pair rather than collapsing.
$source_t:="&amp; &lt; &gt;"
$encoded_t:=Fnd_Pref_XmlEncode($source_t)
Fnd_Test_Assert($encoded_t="&amp;amp; &amp;lt; &amp;gt;"; "an escape sequence should itself be escaped but gave \""+$encoded_t+"\"")
Fnd_Test_Assert(Fnd_Pref_XmlDecode($encoded_t)=$source_t; "and should decode back to itself")

// The full corpus, round tripped through the pair.
$source_t:="<a href=\"x\">Tom & Jerry's</a>"
Fnd_Test_Assert(Fnd_Pref_XmlDecode(Fnd_Pref_XmlEncode($source_t))=$source_t; "the reserved characters should round trip")

// Characters above 127 are left alone by design; the file's encoding was
//   supposed to carry them.
$source_t:="caf"+Char(233)+" na"+Char(239)+"ve"
Fnd_Test_Assert(Fnd_Pref_XmlEncode($source_t)=$source_t; "accented characters should not be escaped")

// A line ending is not reserved either, so it passes through untouched.
$source_t:="first"+Char(Carriage return)+"second"
Fnd_Test_Assert(Fnd_Pref_XmlEncode($source_t)=$source_t; "a carriage return should not be escaped")

//MARK:- Fnd_Pref_Iso2Utf8

Fnd_Test_Assert(Fnd_Pref_Iso2Utf8("")=""; "the empty string should convert to itself")
Fnd_Test_Assert(Fnd_Pref_Iso2Utf8("plain ASCII")="plain ASCII"; "ASCII should pass through unchanged")

// A character in the Latin-1 range becomes the two characters whose codes are
//   its UTF-8 bytes. That was right when 4D text was a byte string; it is not
//   now, and it is why an accented preference comes back doubled.
Fnd_Test_Assert(Fnd_Pref_Iso2Utf8(Char(233))=(Char(195)+Char(169)); "e-acute should expand to two characters")
Fnd_Test_Assert(Length(Fnd_Pref_Iso2Utf8(Char(233)))=2; "and should be two characters long")

// Above U+07FF the arithmetic runs out of room and the result is not a UTF-8
//   byte pair at all — the first character is above 255. Nothing in the module
//   can read it back.
Fnd_Test_Assert(Character code(Fnd_Pref_Iso2Utf8(Char(0x4E2D))[[1]])>255; "a character above U+07FF produces something that is not a byte")

// The destination is pre-sized to the pre-v11 text limit and the loop stops
//   there, so a long preference is truncated rather than converted.
$source_t:=""

While (Length($source_t)<40000)
	$source_t:=$source_t+"0123456789"
End while 

$result_t:=Fnd_Pref_Iso2Utf8($source_t)
Fnd_Test_Assert(Length($result_t)<Length($source_t); "a long string is truncated: "+String(Length($source_t))+" in, "+String(Length($result_t))+" out")
Fnd_Test_Assert(Length($result_t)=(MAXTEXTLENBEFOREV11-1); "truncated to one short of the pre-v11 limit but gave "+String(Length($result_t)))

//MARK:- the preferences file round trip

// The whole point of the local file. Everything above lives in the arrays; this
//   is what survives being written out and read back.
Fnd_Pref_SetText("Test_Fnd_Pref reserved"; "<a href=\"x\">Tom & Jerry's</a>")
Fnd_Pref_SetText("Test_Fnd_Pref accented"; "caf"+Char(233))
Fnd_Pref_SetText("Test_Fnd_Pref line ending"; "first"+Char(Carriage return)+"second")
Fnd_Pref_SetText("Test_Fnd_Pref wide"; Char(0x4E2D))

$source_t:=""

While (Length($source_t)<40000)
	$source_t:=$source_t+"0123456789"
End while 

Fnd_Pref_SetText("Test_Fnd_Pref long"; $source_t)

Fnd_Pref_SaveLocalPrefs

Fnd_Test_Assert(Test path name($path_t)=Is a document; "the preferences file should have been written")

// The shape of it, so the storage cannot quietly go back to strings.
$contents_o:=JSON Parse(Document to text($path_t; "UTF-8"))

Fnd_Test_Assert($contents_o#Null; "the file should be readable JSON")
Fnd_Test_Assert($contents_o.format=Fnd_Pref_FileFormat; "and carry the format number but carries "+String($contents_o.format))
Fnd_Test_Assert($contents_o.preferences#Null; "and hold a preferences object")
Fnd_Test_Assert(Value type($contents_o.preferences["Test_Fnd_Pref text"].value)=Is text; "text should be stored as JSON text")
Fnd_Test_Assert(Value type($contents_o.preferences["Test_Fnd_Pref true"].value)=Is boolean; "a boolean should be stored as JSON true, not as a string")
Fnd_Test_Assert(Value type($contents_o.preferences["Test_Fnd_Pref longint"].value)=Is real; "a number should be stored as a JSON number")
Fnd_Test_Assert(Value type($contents_o.preferences["Test_Fnd_Pref object"].value)=Is object; "an object should be nested, not stringified")
Fnd_Test_Assert($contents_o.preferences["Test_Fnd_Pref object"].value.nested.deep; "and keep its nesting")

// The type is recorded because JSON cannot tell a long integer from a real,
//   and because a window has no JSON type at all.
Fnd_Test_Assert($contents_o.preferences["Test_Fnd_Pref longint"].type=Is longint; "the long integer should record Is longint")
Fnd_Test_Assert($contents_o.preferences["Test_Fnd_Pref real"].type=Is real; "and the real Is real, so the two are told apart")
Fnd_Test_Assert($contents_o.preferences["Test_Fnd_Pref window"].type=-1; "and a window its own -1")

// Nothing but the local preferences is in there. The shared and labelled ones
//   never reach the store and a server one is skipped by scope.
$localCount_i:=0

For each ($name_t; Storage.Fnd.Pref.preferences)
	
	If ((Num(Storage.Fnd.Pref.preferences[$name_t].scope)=Fnd_Pref_Local) & ($name_t#""))
		$localCount_i:=$localCount_i+1
	End if 
	
End for each 

Fnd_Test_Assert(OB Keys($contents_o.preferences).length=$localCount_i; "the file should hold the "+String($localCount_i)+" local preferences but holds "+String(OB Keys($contents_o.preferences).length))

// Empty the arrays so what comes back is what the file holds, not what was
//   already in memory.
Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 

Fnd_Pref_LoadLocalPrefs

Fnd_Test_Assert(OB Keys(Storage.Fnd.Pref.preferences).length>0; "the file should have put something back")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref text")
Fnd_Test_Assert($result_t="another value"; "plain text should survive the file but gave \""+$result_t+"\"")

$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref true")
Fnd_Test_Assert($result_b; "True should survive the file")

$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref false"; True)
Fnd_Test_Assert(Not($result_b); "False should survive the file")

$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref longint")
Fnd_Test_Assert($result_i=42; "a long integer should survive the file but gave "+String($result_i))

$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref negative")
Fnd_Test_Assert($result_i=-17; "a negative long integer should survive the file but gave "+String($result_i))

$result_r:=Fnd_Pref_GetReal("Test_Fnd_Pref real")
Fnd_Test_Assert($result_r=3.25; "a real should survive the file but gave "+String($result_r))

$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref object")
Fnd_Test_Assert($result_o.name="a name"; "an object should survive the file but gave \""+String($result_o.name)+"\"")
Fnd_Test_Assert($result_o.nested.deep; "including its nested properties")

$left_i:=0
$top_i:=0
$right_i:=0
$bottom_i:=0
Fnd_Pref_GetWindow("Test_Fnd_Pref window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert($left_i=10; "a window should survive the file but the left is "+String($left_i))
Fnd_Test_Assert($bottom_i=220; "and its bottom is "+String($bottom_i))

// The reserved characters are the case the escaping exists for.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref reserved")
Fnd_Test_Assert($result_t="<a href=\"x\">Tom & Jerry's</a>"; "the reserved characters should survive the file but gave \""+$result_t+"\"")

// A character above 127 survives now. Under the plist it did not:
//   Fnd_Pref_Iso2Utf8 expanded it into the two characters of its UTF-8 form and
//   4D encoded those two as UTF-8 in turn, so it was written doubled and came
//   back doubled. JSON Stringify and setText do the encoding once.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref accented")
Fnd_Test_Assert($result_t=("caf"+Char(233)); "an accented preference should survive the file but gave \""+$result_t+"\"")

// And a character above U+07FF, which the old writer could not represent at all.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref wide")
Fnd_Test_Assert($result_t=Char(0x4E2D); "a character above U+07FF should survive the file")

// A carriage return stays a carriage return. Under the plist it came back as a
//   line feed, XML normalising line endings on parse with nothing to put them
//   back.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref line ending")
Fnd_Test_Assert($result_t=("first"+Char(Carriage return)+"second"); "a carriage return should survive the file")
Fnd_Test_Assert(Character code($result_t[[6]])=13; "and stay a carriage return, but the sixth character is "+String(Character code($result_t[[6]])))

// A value longer than the pre-v11 text limit is no longer truncated, the
//   32000 character destination buffer having gone with the plist writer.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref long")
Fnd_Test_Assert(Length($result_t)=40000; "a 40000 character preference should survive whole but came back "+String(Length($result_t))+" long")

// Which means a stored object, being pretty printed JSON, is re-parsed from
//   text whose line endings changed. JSON does not care, so the object is
//   still right — but the text it was stored as is not what was written.
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref object"]
Fnd_Test_Assert($entry_o#Null; "the object should be back in the store")

//MARK:- Fnd_Pref_Utf8ToText

// The inverse of what the old writer did, and the whole of the repair.
Fnd_Test_Assert(Fnd_Pref_Utf8ToText("")=""; "the empty string should convert to itself")
Fnd_Test_Assert(Fnd_Pref_Utf8ToText("plain ASCII")="plain ASCII"; "ASCII should pass through unchanged")
Fnd_Test_Assert(Fnd_Pref_Utf8ToText(Char(195)+Char(169))=Char(233); "a doubled e-acute should collapse back")
Fnd_Test_Assert(Fnd_Pref_Utf8ToText("caf"+Char(195)+Char(169))=("caf"+Char(233)); "in the middle of a word too")
Fnd_Test_Assert(Fnd_Pref_Utf8ToText(Char(195)+Char(169)+Char(195)+Char(169))=(Char(233)+Char(233)); "two in a row should both collapse")

// It has to be safe to run over text that was never doubled, since a file may
//   hold both.
Fnd_Test_Assert(Fnd_Pref_Utf8ToText(Char(233))=Char(233); "an already whole character should be left alone")
Fnd_Test_Assert(Fnd_Pref_Utf8ToText("<a href=\"x\">Tom & Jerry's</a>")="<a href=\"x\">Tom & Jerry's</a>"; "reserved characters should be left alone")
Fnd_Test_Assert(Fnd_Pref_Utf8ToText("first"+Char(Carriage return)+"second")=("first"+Char(Carriage return)+"second"); "a line ending should be left alone")

// A lead byte with nothing after it, which a truncated file could hold.
Fnd_Test_Assert(Fnd_Pref_Utf8ToText("a"+Char(195))=("a"+Char(195)); "a lead with no continuation should be left alone")

// 0xC0 and 0xC1 are leads the old writer could never produce, so an A-grave
//   followed by something in the continuation range is not mistaken for one.
Fnd_Test_Assert(Fnd_Pref_Utf8ToText(Char(0x00C0)+Char(0x0080))=(Char(0x00C0)+Char(0x0080)); "an unreachable lead should be left alone")

// The property that matters, over the whole range the old writer could encode:
//   the repair is exactly its inverse. Fnd_Pref_Iso2Utf8 is kept for this.
$element_i:=1

While ($element_i<=0x07FF)
	
	If (Fnd_Pref_Utf8ToText(Fnd_Pref_Iso2Utf8(Char($element_i)))#Char($element_i))
		Fnd_Test_Assert(False; "the repair should undo the expansion at code point "+String($element_i))
	End if 
	
	$element_i:=$element_i+1
	
End while 

Fnd_Test_Assert(True; "the repair undoes the expansion for every code point up to U+07FF")

//MARK:- converting a legacy preferences file

// End to end: build the file the old writer would have built, take the JSON one
//   away, and read. This is what an existing installation does the first time
//   it runs the new code.
$legacyFileExisted_b:=(Test path name($legacyPath_t)=Is a document)
$legacyText_t:=""

If ($legacyFileExisted_b)
	$legacyText_t:=Document to text($legacyPath_t)
End if 

// Written exactly as Fnd_Pref_SaveLocalPrefs used to write it: XML escaped,
//   then run through Fnd_Pref_Iso2Utf8, then encoded UTF-8 by 4D on the way out.
$source_t:="<?xml version=\"1.0\" encoding=\"UTF-8\"?>\r"
$source_t:=$source_t+"<!DOCTYPE plist PUBLIC \"-//Apple Computer//DTD PLIST 1.0//EN\" \"http://www.apple.com/DTDs/PropertyList-1.0.dtd\">\r"
$source_t:=$source_t+"<plist version=\"1.0\">\r\t<dict>\r"
$source_t:=$source_t+"\t\t<key>Test_Fnd_Pref legacy accented</key>\r\t\t<string>"+Fnd_Pref_XmlEncode("caf"+Char(233))+"</string>\r"
$source_t:=$source_t+"\t\t<key>Test_Fnd_Pref legacy reserved</key>\r\t\t<string>"+Fnd_Pref_XmlEncode("<a href=\"x\">Tom & Jerry's</a>")+"</string>\r"
$source_t:=$source_t+"\t\t<key>Test_Fnd_Pref legacy plain</key>\r\t\t<string>plain</string>\r"
$source_t:=$source_t+"\t\t<key>Test_Fnd_Pref legacy true</key>\r\t\t<true/>\r"
$source_t:=$source_t+"\t\t<key>Test_Fnd_Pref legacy number</key>\r\t\t<integer>77</integer>\r"
$source_t:=$source_t+"\t\t<key>Test_Fnd_Pref legacy window</key>\r\t\t<dict>\r"
$source_t:=$source_t+"\t\t\t<key>left</key>\r\t\t\t<integer>11</integer>\r"
$source_t:=$source_t+"\t\t\t<key>top</key>\r\t\t\t<integer>22</integer>\r"
$source_t:=$source_t+"\t\t\t<key>right</key>\r\t\t\t<integer>333</integer>\r"
$source_t:=$source_t+"\t\t\t<key>bottom</key>\r\t\t\t<integer>244</integer>\r"
$source_t:=$source_t+"\t\t</dict>\r"
$source_t:=$source_t+"\t</dict>\r</plist>\r"

// Create document and SEND PACKET, exactly as Fnd_Pref_SaveLocalPrefs used to.
//   Not for fidelity alone: TEXT TO DOCUMENT writes a UTF-8 BOM - every file the
//   scheduler writes starts EF BB BF - and DOM Parse XML variable returns
//   nothing at all for a plist that begins with one.
$docRef_time:=Create document($legacyPath_t; "")
SEND PACKET($docRef_time; Fnd_Pref_Iso2Utf8($source_t))
CLOSE DOCUMENT($docRef_time)

// No JSON file, so the legacy one is what there is to read.
DELETE DOCUMENT($path_t)

Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 

Fnd_Pref_LoadLocalPrefs

Fnd_Test_Assert(OB Keys(Storage.Fnd.Pref.preferences).length>0; "the legacy file should have been read")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref legacy plain")
Fnd_Test_Assert($result_t="plain"; "plain text should convert but gave \""+$result_t+"\"")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref legacy reserved")
Fnd_Test_Assert($result_t="<a href=\"x\">Tom & Jerry's</a>"; "the reserved characters should convert but gave \""+$result_t+"\"")

// The repair. On disk this is "caf" followed by the two characters the old
//   writer left; it comes back as what was meant.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref legacy accented")
Fnd_Test_Assert($result_t=("caf"+Char(233)); "an accented preference should be repaired on the way in but gave \""+$result_t+"\"")

$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref legacy true")
Fnd_Test_Assert($result_b; "a boolean should convert")

$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref legacy number")
Fnd_Test_Assert($result_i=77; "a long integer should convert but gave "+String($result_i))

$left_i:=0
$top_i:=0
$right_i:=0
$bottom_i:=0
Fnd_Pref_GetWindow("Test_Fnd_Pref legacy window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert($left_i=11; "a window should convert but the left is "+String($left_i))
Fnd_Test_Assert($bottom_i=244; "and the bottom is "+String($bottom_i))

// Saving now writes JSON, and from then on the JSON is what is read. The
//   legacy file is left where it is rather than deleted.
Fnd_Pref_SaveLocalPrefs

Fnd_Test_Assert(Test path name($path_t)=Is a document; "saving after a conversion should write the JSON file")
Fnd_Test_Assert(Test path name($legacyPath_t)=Is a document; "and leave the legacy file alone")

$contents_o:=JSON Parse(Document to text($path_t; "UTF-8"))
Fnd_Test_Assert($contents_o.preferences["Test_Fnd_Pref legacy accented"].value=("caf"+Char(233)); "and carry the repaired value into JSON, but carries \""+String($contents_o.preferences["Test_Fnd_Pref legacy accented"].value)+"\"")

// A second read now finds the JSON, not the plist.
Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 

Fnd_Pref_LoadLocalPrefs

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref legacy accented")
Fnd_Test_Assert($result_t=("caf"+Char(233)); "the converted value should survive the second read but gave \""+$result_t+"\"")

// Repairing is not idempotent by accident: reading the JSON does not run the
//   repair again, so a value that legitimately holds the doubled sequence is
//   safe once it has been converted.
Fnd_Pref_SetText("Test_Fnd_Pref doubled on purpose"; "caf"+Char(195)+Char(169))
Fnd_Pref_SaveLocalPrefs

Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 

Fnd_Pref_LoadLocalPrefs

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref doubled on purpose")
Fnd_Test_Assert($result_t=("caf"+Char(195)+Char(169)); "text that really is doubled should stay that way in JSON but gave \""+$result_t+"\"")

//MARK:- shared preferences, through the methods

// Scope Fnd_Pref_Shared does not go into the arrays at all. It is written
//   straight to [Fnd_Pref] under the Fnd_Pref_SharedName owner, and read back
//   by Fnd_Pref_GetSharedValue when the arrays miss.
Fnd_Pref_SetText("Test_Fnd_Pref shared text"; "shared value"; Fnd_Pref_Shared)

Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref shared text"]=Null; "a shared preference should not be in the local arrays")

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref shared text")
Fnd_Test_Assert($selection_es.length=1; "a shared preference should be one row in [Fnd_Pref] but there are "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Value="shared value"; "and should hold the value")
Fnd_Test_Assert($selection_es.first().Type=Is text; "and its type")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref shared text")
Fnd_Test_Assert($result_t="shared value"; "a shared preference should be readable but gave \""+$result_t+"\"")

Fnd_Pref_SetBoolean("Test_Fnd_Pref shared boolean"; True; Fnd_Pref_Shared)
$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref shared boolean")
Fnd_Test_Assert($result_b; "a shared boolean should be readable")

Fnd_Pref_SetLongInt("Test_Fnd_Pref shared longint"; 7; Fnd_Pref_Shared)
$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref shared longint")
Fnd_Test_Assert($result_i=7; "a shared long integer should be readable but gave "+String($result_i))

// A local preference of the same name is found first, so it hides the shared
//   one rather than the other way about.
Fnd_Pref_SetText("Test_Fnd_Pref shared text"; "local value")
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref shared text")
Fnd_Test_Assert($result_t="local value"; "a local preference should hide the shared one but gave \""+$result_t+"\"")

// Changing the type of a shared preference replaces its row. Until 2026-08-14
//   Fnd_Pref_SaveServerPreference had the type in its query, so the old row was
//   left behind and the name had two, with record order deciding which was read.
Fnd_Pref_SetText("Test_Fnd_Pref retyped"; "was text"; Fnd_Pref_Shared)
Fnd_Pref_SetLongInt("Test_Fnd_Pref retyped"; 1; Fnd_Pref_Shared)

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref retyped")
Fnd_Test_Assert($selection_es.length=1; "a retyped shared preference should still be one row but there are "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Type=Is longint; "and should carry the new type but carries "+String($selection_es.first().Type))
Fnd_Test_Assert($selection_es.first().Value="1"; "and the new value but holds \""+$selection_es.first().Value+"\"")

$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref retyped")
Fnd_Test_Assert($result_i=1; "so the retyped preference reads back as the new type but gave "+String($result_i))

//MARK:- server preferences, the third scope

// Scope Fnd_Pref_Server is the roaming one: it lives in [Fnd_Pref] like a
//   shared preference, but owned by the user name rather than by
//   Fnd_Pref_SharedName, so it follows one user between machines.
Fnd_Pref_SetText("Test_Fnd_Pref server text"; "server value"; Fnd_Pref_Server)

$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref server text"]
Fnd_Test_Assert($entry_o#Null; "a server preference should be in the store, unlike a shared one")
Fnd_Test_Assert(Num($entry_o.scope)=Fnd_Pref_Server; "and should carry the server scope but carries "+String(Num($entry_o.scope)))
Fnd_Test_Assert(Bool($entry_o.modified); "and should be marked modified")

// Unlike a shared preference, nothing reaches the data file until the
//   preferences are saved. A crash before that loses it.
$selection_es:=ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref server text")
Fnd_Test_Assert($selection_es.length=0; "a server preference should not be written until save, but "+String($selection_es.length)+" rows exist")

Fnd_Pref_SaveServerPrefs

$selection_es:=ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref server text")
Fnd_Test_Assert($selection_es.length=1; "saving should write one row but wrote "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Owner=Fnd_Pref_UserName; "and should own it by user name but owns it as \""+$selection_es.first().Owner+"\"")
Fnd_Test_Assert($selection_es.first().Owner#Fnd_Pref_SharedName; "which is not the shared owner")
Fnd_Test_Assert($selection_es.first().Value="server value"; "and should hold the value")

// It is read from the arrays, which Fnd_Pref_LoadServerPrefs filled at startup,
//   not from the data file on each read the way a shared preference is.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref server text")
Fnd_Test_Assert($result_t="server value"; "a server preference should be readable but gave \""+$result_t+"\"")

// And it is kept out of the local file, which takes scope 0 only.
Fnd_Pref_SaveLocalPrefs
Fnd_Test_Assert(Position("Test_Fnd_Pref server text"; Document to text($path_t))=0; "a server preference should not be in the local file")

// The trap. Fnd_Pref_SetValue writes the scope unconditionally and the setters
//   default it to Fnd_Pref_Local, so setting an existing server preference
//   without naming the scope again silently demotes it — and the next save
//   deletes its row rather than updating it.
Fnd_Pref_SetText("Test_Fnd_Pref server text"; "changed without a scope")

$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref server text"]
Fnd_Test_Assert(Num($entry_o.scope)=Fnd_Pref_Local; "a plain setter demotes a server preference to local, and left scope "+String(Num($entry_o.scope)))

Fnd_Pref_SaveServerPrefs

$selection_es:=ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref server text")
Fnd_Test_Assert($selection_es.length=0; "and the next save drops its row, but "+String($selection_es.length)+" remain")

// The scope on a getter is only used when it has to store the default. It does
//   not say which scope to read from, and it does not promote an existing one.
Fnd_Pref_SetText("Test_Fnd_Pref scope on get"; "already local")
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref scope on get"; "unused default"; Fnd_Pref_Server)

$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref scope on get"]
Fnd_Test_Assert(Num($entry_o.scope)=Fnd_Pref_Local; "a scope on a getter does not promote an existing preference, and left scope "+String(Num($entry_o.scope)))

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref created at server"; "created here"; Fnd_Pref_Server)
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref created at server"]
Fnd_Test_Assert(Num($entry_o.scope)=Fnd_Pref_Server; "but a default it has to store is stored at the named scope, and gave "+String(Num($entry_o.scope)))

//MARK:- ds.Fnd_Pref, the class

// setShared writes the owner as Fnd_Pref_SharedName, the string the rest of the
//   module uses.
ds.Fnd_Pref.setShared("Test_Fnd_Pref class text"; "written by the class")

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref class text")
Fnd_Test_Assert($selection_es.length=1; "setShared should write one row but wrote "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Value="written by the class"; "and should hold the value")

// The methods can read what the class wrote.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref class text")
Fnd_Test_Assert($result_t="written by the class"; "the methods should read what the class wrote but gave \""+$result_t+"\"")

// And getShared reads it. Until 2026-08-14 this project's copy queried Owner
//   against Fnd_Pref_Shared, the scope constant 2, where setShared writes
//   Fnd_Pref_SharedName, the string "Fnd_Pref_Shared" — so it matched nothing
//   it had ever written and always handed the default back. Measured here on
//   2026-08-14. The copies the hosts carry never had it.
$result_v:=ds.Fnd_Pref.getShared("Test_Fnd_Pref class text"; "the default")
Fnd_Test_Assert($result_v="written by the class"; "getShared should read what setShared wrote but gave \""+String($result_v)+"\"")

// With no default the stored value is returned unconditionally, type matching
//   not being asked for.
$result_v:=ds.Fnd_Pref.getShared("Test_Fnd_Pref class text")
Fnd_Test_Assert($result_v="written by the class"; "and with no default gives the stored value, but gave \""+String($result_v)+"\"")

// It also reads what the methods wrote, the two routes agreeing on the owner.
$result_v:=ds.Fnd_Pref.getShared("Test_Fnd_Pref shared boolean"; False)
Fnd_Test_Assert($result_v; "getShared should read what the methods wrote")

// A row under the scope number rather than the owner name is no longer found,
//   which is the other half of the same fix.
$entity_e:=ds.Fnd_Pref.new()
$entity_e.Owner:=String(Fnd_Pref_Shared)
$entity_e.Name:="Test_Fnd_Pref class probe"
$entity_e.setTypedValue("found under the scope number")
$entity_e.save()

$result_v:=ds.Fnd_Pref.getShared("Test_Fnd_Pref class probe"; "the default")
Fnd_Test_Assert($result_v="the default"; "a row owned by \"2\" is not a shared preference, and gave \""+String($result_v)+"\"")

// A default of a different type from the stored value is returned instead, the
//   type matching the class documents.
$result_v:=ds.Fnd_Pref.getShared("Test_Fnd_Pref class text"; 99)
Fnd_Test_Assert($result_v=99; "a stored text against a numeric default should give the default but gave \""+String($result_v)+"\"")

// Except across the two numeric types, which the class treats as one bucket.
ds.Fnd_Pref.setShared("Test_Fnd_Pref class number"; 12)
$result_v:=ds.Fnd_Pref.getShared("Test_Fnd_Pref class number"; 1.5)
Fnd_Test_Assert($result_v=12; "a stored number should match a real default but gave \""+String($result_v)+"\"")

// setShared finds the row it wrote last time rather than adding another. Its
//   find query had the same Fnd_Pref_Shared for Fnd_Pref_SharedName mix-up as
//   getShared's until 2026-08-14. Whether that produced a duplicate per call
//   was never measured against the unfixed code - it is what reading it says -
//   so this pins the behaviour rather than the history. This project's copy is
//   the only one that had it; the hosts' copies never did.
ds.Fnd_Pref.setShared("Test_Fnd_Pref class text"; "written again")
ds.Fnd_Pref.setShared("Test_Fnd_Pref class text"; "and again")

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref class text")
Fnd_Test_Assert($selection_es.length=1; "three setShared calls should leave one row but left "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Value="and again"; "holding the last value written but holds \""+$selection_es.first().Value+"\"")

//MARK:- labelled preferences, the scope the caller names

// Any text in place of a scope constant is a label: its own namespace in
//   [Fnd_Pref], owned by the label rather than by the shared name or a user.
Fnd_Pref_SetText("Test_Fnd_Pref labelled"; "in the label"; "Test_Fnd_Pref Site")

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; "Test_Fnd_Pref Site"; "Test_Fnd_Pref labelled")
Fnd_Test_Assert($selection_es.length=1; "a labelled preference should be one row but there are "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Owner="Test_Fnd_Pref Site"; "owned by the label but owned by \""+$selection_es.first().Owner+"\"")

// Written through at once, like a shared preference rather than a server one.
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref labelled"]=Null; "a labelled preference should not be in the local arrays")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref labelled"; ""; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_t="in the label"; "a labelled preference should be readable but gave \""+$result_t+"\"")

// The label is a namespace, not a fallback. The same name in another label,
//   and locally, are three different preferences.
Fnd_Pref_SetText("Test_Fnd_Pref labelled"; "in the other label"; "Test_Fnd_Pref Other")
Fnd_Pref_SetText("Test_Fnd_Pref labelled"; "local")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref labelled"; ""; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_t="in the label"; "the first label should be unchanged but gave \""+$result_t+"\"")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref labelled"; ""; "Test_Fnd_Pref Other")
Fnd_Test_Assert($result_t="in the other label"; "the second label should hold its own but gave \""+$result_t+"\"")

$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref labelled")
Fnd_Test_Assert($result_t="local"; "and the local one should be untouched but gave \""+$result_t+"\"")

// A local preference of the same name does not shadow a labelled read, which
//   is the difference between a label and the shared scope.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref labelled"; "not this"; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_t="in the label"; "a local preference should not shadow a label but gave \""+$result_t+"\"")

// Every type goes into a label.
Fnd_Pref_SetBoolean("Test_Fnd_Pref labelled boolean"; True; "Test_Fnd_Pref Site")
$result_b:=Fnd_Pref_GetBoolean("Test_Fnd_Pref labelled boolean"; False; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_b; "a labelled boolean should round trip")

Fnd_Pref_SetLongInt("Test_Fnd_Pref labelled longint"; 5; "Test_Fnd_Pref Site")
$result_i:=Fnd_Pref_GetLongInt("Test_Fnd_Pref labelled longint"; 0; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_i=5; "a labelled long integer should round trip but gave "+String($result_i))

Fnd_Pref_SetReal("Test_Fnd_Pref labelled real"; 2.5; "Test_Fnd_Pref Site")
$result_r:=Fnd_Pref_GetReal("Test_Fnd_Pref labelled real"; 0; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_r=2.5; "a labelled real should round trip but gave "+String($result_r))

Fnd_Pref_SetObject("Test_Fnd_Pref labelled object"; {site: "Acme"}; "Test_Fnd_Pref Site")
$result_o:=Fnd_Pref_GetObject("Test_Fnd_Pref labelled object"; {}; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_o.site="Acme"; "a labelled object should round trip but gave \""+String($result_o.site)+"\"")

// A default handed to a labelled read is stored in the label, as it would be
//   at any other scope.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref labelled default"; "the default"; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_t="the default"; "a labelled default should be returned but gave \""+$result_t+"\"")

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; "Test_Fnd_Pref Site"; "Test_Fnd_Pref labelled default")
Fnd_Test_Assert($selection_es.length=1; "and stored in the label, but there are "+String($selection_es.length)+" rows")

// Setting the same labelled name again replaces its row rather than adding one.
Fnd_Pref_SetText("Test_Fnd_Pref labelled"; "replaced"; "Test_Fnd_Pref Site")

$selection_es:=ds.Fnd_Pref.query("Owner = :1 & Name = :2"; "Test_Fnd_Pref Site"; "Test_Fnd_Pref labelled")
Fnd_Test_Assert($selection_es.length=1; "a labelled preference should still be one row but there are "+String($selection_es.length))
Fnd_Test_Assert($selection_es.first().Value="replaced"; "holding the new value but holds \""+$selection_es.first().Value+"\"")

// Fnd_Pref_SharedName as a label reaches the shared namespace, the two being
//   the same thing said two ways.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref class text"; ""; Fnd_Pref_SharedName)
Fnd_Test_Assert($result_t="and again"; "the shared name used as a label should reach the shared preferences but gave \""+$result_t+"\"")

//MARK:- the class, by label

ds.Fnd_Pref.setNamed("Test_Fnd_Pref Site"; "Test_Fnd_Pref by class"; "class wrote this")

$result_v:=ds.Fnd_Pref.getNamed("Test_Fnd_Pref Site"; "Test_Fnd_Pref by class"; "the default")
Fnd_Test_Assert($result_v="class wrote this"; "getNamed should read what setNamed wrote but gave \""+String($result_v)+"\"")

// The methods and the class agree on the namespace, either way round.
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref by class"; ""; "Test_Fnd_Pref Site")
Fnd_Test_Assert($result_t="class wrote this"; "the methods should read what the class wrote but gave \""+$result_t+"\"")

$result_v:=ds.Fnd_Pref.getNamed("Test_Fnd_Pref Site"; "Test_Fnd_Pref labelled"; "")
Fnd_Test_Assert($result_v="replaced"; "and the class should read what the methods wrote but gave \""+String($result_v)+"\"")

// namesFor lists a namespace, which is what an editor needs.
$namespace_c:=ds.Fnd_Pref.namesFor("Test_Fnd_Pref Site")
Fnd_Test_Assert($namespace_c.length=7; "the label should hold seven names but holds "+String($namespace_c.length))
Fnd_Test_Assert($namespace_c.indexOf("Test_Fnd_Pref by class")>=0; "including the one the class wrote")

$namespace_c:=ds.Fnd_Pref.namesFor("Test_Fnd_Pref Nothing Here")
Fnd_Test_Assert($namespace_c.length=0; "an unused label should hold nothing but holds "+String($namespace_c.length))

// owners lists the namespaces themselves.
$owners_c:=ds.Fnd_Pref.owners()
Fnd_Test_Assert($owners_c.indexOf("Test_Fnd_Pref Site")>=0; "the owners should include the label")
Fnd_Test_Assert($owners_c.indexOf(Fnd_Pref_SharedName)>=0; "and the shared name")

// removeNamed is the delete the module has never had.
Fnd_Test_Assert(ds.Fnd_Pref.removeNamed("Test_Fnd_Pref Site"; "Test_Fnd_Pref by class"); "removeNamed should report dropping a row")

$result_v:=ds.Fnd_Pref.getNamed("Test_Fnd_Pref Site"; "Test_Fnd_Pref by class"; "the default")
Fnd_Test_Assert($result_v="the default"; "and the preference should be gone, but gave \""+String($result_v)+"\"")

Fnd_Test_Assert(Not(ds.Fnd_Pref.removeNamed("Test_Fnd_Pref Site"; "Test_Fnd_Pref by class")); "removing it twice should report nothing to drop")

//MARK:- Fnd_Pref_Remove

// The delete the module never had. Local first.
Fnd_Pref_SetText("Test_Fnd_Pref to remove"; "here for now")
Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref to remove")="here for now"; "the preference should be there to start with")

Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref to remove"); "removing it should report that there was one")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref to remove"]=Null; "and it should be gone from the arrays")
Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref to remove")=""; "and read back empty")

// Removing what is not there is not an error, it is False.
Fnd_Test_Assert(Not(Fnd_Pref_Remove("Test_Fnd_Pref to remove")); "removing it twice should report nothing to remove")
Fnd_Test_Assert(Not(Fnd_Pref_Remove("Test_Fnd_Pref never existed")); "removing a name that was never stored should report the same")

// A preference with no name was never stored, so there is nothing to complain
//   about and nothing to remove.
Fnd_Test_Assert(Not(Fnd_Pref_Remove("")); "removing a nameless preference should be False rather than an error")

// The five arrays are parallel and are cut at one index. If they fall out of
//   step every value below the hole is silently reassigned to the wrong name,
//   so the neighbours are what this really tests.
Fnd_Pref_SetText("Test_Fnd_Pref neighbour one"; "first")
Fnd_Pref_SetLongInt("Test_Fnd_Pref neighbour two"; 222)
Fnd_Pref_SetBoolean("Test_Fnd_Pref neighbour three"; True)
Fnd_Pref_SetReal("Test_Fnd_Pref neighbour four"; 4.5)

Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref neighbour two"); "the middle one should be removed")

Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref neighbour one")="first"; "the one above should be untouched but gave \""+Fnd_Pref_GetText("Test_Fnd_Pref neighbour one")+"\"")
Fnd_Test_Assert(Fnd_Pref_GetBoolean("Test_Fnd_Pref neighbour three"); "the one below should keep its value")
Fnd_Test_Assert(Fnd_Pref_GetReal("Test_Fnd_Pref neighbour four")=4.5; "and so should the next, which gave "+String(Fnd_Pref_GetReal("Test_Fnd_Pref neighbour four")))

// Its type and scope moved up with it, not just its name.
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref neighbour three"]
Fnd_Test_Assert(Num($entry_o.type)=Is boolean; "the type array should still line up but gives "+String(Num($entry_o.type)))
Fnd_Test_Assert(String($entry_o.value)="true"; "and the value array, which gives \""+String($entry_o.value)+"\"")
Fnd_Test_Assert(Num($entry_o.scope)=Fnd_Pref_Local; "and the scope array, which gives "+String(Num($entry_o.scope)))

// A window, which is what the editor's reset does.
Fnd_Pref_SetWindow("Test_Fnd_Pref window to reset"; 5; 6; 7; 8)
Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref window to reset"); "a window preference should be removable")

$left_i:=-1
Fnd_Pref_GetWindow("Test_Fnd_Pref window to reset"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert($left_i=-1; "and the window then reads as unset, leaving the caller's default, but gave "+String($left_i))

// Out of the file at the next save, which is where a local preference lives.
Fnd_Pref_SetText("Test_Fnd_Pref in the file"; "written")
Fnd_Pref_SaveLocalPrefs
Fnd_Test_Assert(Position("Test_Fnd_Pref in the file"; Document to text($path_t; "UTF-8"))>0; "it should reach the file first")

Fnd_Pref_Remove("Test_Fnd_Pref in the file")
Fnd_Pref_SaveLocalPrefs
Fnd_Test_Assert(Position("Test_Fnd_Pref in the file"; Document to text($path_t; "UTF-8"))=0; "and be out of the file after the next save")

// Shared, which is a row rather than an array entry and goes at once.
Fnd_Pref_SetText("Test_Fnd_Pref shared to remove"; "shared value"; Fnd_Pref_Shared)
Fnd_Test_Assert(ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref shared to remove").length=1; "the shared row should be there first")

Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref shared to remove"; Fnd_Pref_Shared); "removing it should report that there was one")
Fnd_Test_Assert(ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref shared to remove").length=0; "and the row should be gone at once")

// Labelled, the same but under the caller's own owner, and only that one.
Fnd_Pref_SetText("Test_Fnd_Pref shared name"; "in site"; "Test_Fnd_Pref Site")
Fnd_Pref_SetText("Test_Fnd_Pref shared name"; "in other"; "Test_Fnd_Pref Other")

Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref shared name"; "Test_Fnd_Pref Site"); "a labelled preference should be removable")
Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref shared name"; ""; "Test_Fnd_Pref Site")=""; "and be gone from its label")
Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref shared name"; ""; "Test_Fnd_Pref Other")="in other"; "while the same name in another label is untouched")

// Server, which is the one that is in both places at once.
Fnd_Pref_SetText("Test_Fnd_Pref server to remove"; "roaming"; Fnd_Pref_Server)
Fnd_Pref_SaveServerPrefs

Fnd_Test_Assert(ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref server to remove").length=1; "the server row should be there first")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref server to remove"]#Null; "and its array entry")

Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref server to remove"; Fnd_Pref_Server); "removing it should report that there was one")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref server to remove"]=Null; "the array entry should be gone")
Fnd_Test_Assert(ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref server to remove").length=0; "and so should the row, which is the half a local remove leaves alone")

// Local and Server are the same slot, so either constant removes whichever the
//   preference actually is - and the stored scope, not the asked-for one,
//   decides whether a row goes with it.
Fnd_Pref_SetText("Test_Fnd_Pref server by local"; "roaming"; Fnd_Pref_Server)
Fnd_Pref_SaveServerPrefs

Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref server by local"; Fnd_Pref_Local); "asking at Local removes a server preference too")
Fnd_Test_Assert(ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref server by local").length=0; "and takes its row, because the stored scope is what decides")

// The default scope is Local, as it is on every setter.
Fnd_Pref_SetText("Test_Fnd_Pref default scope"; "local")
Fnd_Test_Assert(Fnd_Pref_Remove("Test_Fnd_Pref default scope"); "no scope means Local")

// A shared preference is not reachable without naming its scope, since the
//   arrays are where an unqualified remove looks.
Fnd_Pref_SetText("Test_Fnd_Pref shared unqualified"; "shared"; Fnd_Pref_Shared)
Fnd_Test_Assert(Not(Fnd_Pref_Remove("Test_Fnd_Pref shared unqualified")); "an unqualified remove does not reach a shared preference")
Fnd_Test_Assert(ds.Fnd_Pref.query("Owner = :1 & Name = :2"; Fnd_Pref_SharedName; "Test_Fnd_Pref shared unqualified").length=1; "and leaves its row alone")

//MARK:- cs.Fnd_PrefEntity

$entity_e:=ds.Fnd_Pref.new()
$entity_e.Owner:="Test_Fnd_Pref Owner"
$entity_e.Name:="Test_Fnd_Pref entity"

$entity_e.setTypedValue("some text")
Fnd_Test_Assert($entity_e.Type=Is text; "text should record its type but recorded "+String($entity_e.Type))
Fnd_Test_Assert($entity_e.Value="some text"; "text should be stored as itself but is \""+$entity_e.Value+"\"")
Fnd_Test_Assert($entity_e.typedValue()="some text"; "text should decode to itself")

$storedInteger_i:=99
$entity_e.setTypedValue($storedInteger_i)
Fnd_Test_Assert($entity_e.Type=Is longint; "an integer should record Is longint but recorded "+String($entity_e.Type))
Fnd_Test_Assert($entity_e.Value="99"; "an integer should be stored as digits but is \""+$entity_e.Value+"\"")
Fnd_Test_Assert($entity_e.typedValue()=99; "an integer should decode to itself")

$storedReal_r:=1.5
$entity_e.setTypedValue($storedReal_r)
Fnd_Test_Assert($entity_e.Type=Is real; "a real should record Is real but recorded "+String($entity_e.Type))
Fnd_Test_Assert($entity_e.typedValue()=1.5; "a real should decode to itself")

$storedBoolean_b:=True
$entity_e.setTypedValue($storedBoolean_b)
Fnd_Test_Assert($entity_e.Type=Is boolean; "a boolean should record Is boolean but recorded "+String($entity_e.Type))
Fnd_Test_Assert($entity_e.Value="true"; "True should be stored as \"true\" but is \""+$entity_e.Value+"\"")
Fnd_Test_Assert($entity_e.typedValue(); "True should decode to itself")

$storedBoolean_b:=False
$entity_e.setTypedValue($storedBoolean_b)
Fnd_Test_Assert($entity_e.Value="false"; "False should be stored as \"false\" but is \""+$entity_e.Value+"\"")
Fnd_Test_Assert(Not($entity_e.typedValue()); "False should decode to itself")

$entity_e.setTypedValue({a: 1; b: "two"})
Fnd_Test_Assert($entity_e.Type=Is object; "an object should record Is object but recorded "+String($entity_e.Type))
Fnd_Test_Assert($entity_e.typedValue().a=1; "an object should decode to itself")
Fnd_Test_Assert($entity_e.typedValue().b="two"; "including its text property")

// An unrecognised stored type is handed back as the raw text rather than
//   raising. Set directly, since setTypedValue would refuse to write it.
$entity_e.Type:=-1
$entity_e.Value:="10, 20, 310, 220"
Fnd_Test_Assert($entity_e.typedValue()="10, 20, 310, 220"; "an unknown stored type comes back as text")

// setTypedValue with a type it does not support is not driven: it calls ASSERT
//   in interpreted mode, which a headless run cannot dismiss.

//MARK:- cs.pref, the module as a class

// Inside Foundation the class store is plain cs.<name>; a host reaches the same
//   class as cs.fnd.pref, through the component namespace setting.
$pref_o:=cs.pref.new()

Fnd_Test_Assert($pref_o.info("version")="6.0"; "the class should report the module's version but gave \""+String($pref_o.info("version"))+"\"")
Fnd_Test_Assert($pref_o.info("name")="Foundation Preferences"; "and its name, but gave \""+String($pref_o.info("name"))+"\"")
Fnd_Test_Assert($pref_o.path()=Fnd_Pref_Path; "path should be the method's answer")
Fnd_Test_Assert($pref_o.userName()=Fnd_Pref_UserName; "userName should be the method's answer")

// Every accessor is a delegation, so what is checked is that it delegates -
//   the behaviour itself is pinned above against the methods.
$pref_o.setText("Test_Fnd_Pref class text value"; "through the class")
Fnd_Test_Assert($pref_o.getText("Test_Fnd_Pref class text value")="through the class"; "text should round trip through the class")
Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref class text value")="through the class"; "and be visible to the methods")

Fnd_Pref_SetText("Test_Fnd_Pref class sees methods"; "through the methods")
Fnd_Test_Assert($pref_o.getText("Test_Fnd_Pref class sees methods")="through the methods"; "and the other way about")

$pref_o.setBoolean("Test_Fnd_Pref class boolean"; True)
Fnd_Test_Assert($pref_o.getBoolean("Test_Fnd_Pref class boolean"); "a boolean should round trip through the class")

$pref_o.setLongInt("Test_Fnd_Pref class longint"; 33)
Fnd_Test_Assert($pref_o.getLongInt("Test_Fnd_Pref class longint")=33; "a long integer should round trip but gave "+String($pref_o.getLongInt("Test_Fnd_Pref class longint")))

$pref_o.setReal("Test_Fnd_Pref class real"; 6.25)
Fnd_Test_Assert($pref_o.getReal("Test_Fnd_Pref class real")=6.25; "a real should round trip but gave "+String($pref_o.getReal("Test_Fnd_Pref class real")))

$pref_o.setObject("Test_Fnd_Pref class object"; {via: "class"})
Fnd_Test_Assert($pref_o.getObject("Test_Fnd_Pref class object").via="class"; "an object should round trip through the class")

// Defaults pass through, including the scope.
Fnd_Test_Assert($pref_o.getText("Test_Fnd_Pref class absent"; "the default")="the default"; "a default should be returned through the class")
Fnd_Test_Assert($pref_o.getLongInt("Test_Fnd_Pref class absent longint"; 8)=8; "and a numeric one")

// A label reaches the same namespace either way.
$pref_o.setText("Test_Fnd_Pref class labelled"; "in the label"; "Test_Fnd_Pref Site")
Fnd_Test_Assert($pref_o.getText("Test_Fnd_Pref class labelled"; ""; "Test_Fnd_Pref Site")="in the label"; "a labelled preference should round trip through the class")
Fnd_Test_Assert(Fnd_Pref_GetText("Test_Fnd_Pref class labelled"; ""; "Test_Fnd_Pref Site")="in the label"; "and be the same one the methods see")

// getWindow is the one function that changes shape rather than passing through:
//   an object in place of four pointers, and Null where the method signals
//   "nothing stored" by leaving the caller's variables alone.
$pref_o.setWindow("Test_Fnd_Pref class window"; {left: 12; top: 34; right: 312; bottom: 234})

$result_o:=$pref_o.getWindow("Test_Fnd_Pref class window")
Fnd_Test_Assert($result_o#Null; "a stored window should come back as an object")
Fnd_Test_Assert($result_o.left=12; "with its left, which gave "+String($result_o.left))
Fnd_Test_Assert($result_o.top=34; "and its top, which gave "+String($result_o.top))
Fnd_Test_Assert($result_o.right=312; "and its right, which gave "+String($result_o.right))
Fnd_Test_Assert($result_o.bottom=234; "and its bottom, which gave "+String($result_o.bottom))

Fnd_Test_Assert($pref_o.getWindow("Test_Fnd_Pref class no window")=Null; "an absent window should be Null rather than a rectangle of zeroes")

// And the method agrees with the class about what was stored.
$left_i:=0
$top_i:=0
$right_i:=0
$bottom_i:=0
Fnd_Pref_GetWindow("Test_Fnd_Pref class window"; ->$left_i; ->$top_i; ->$right_i; ->$bottom_i)
Fnd_Test_Assert($left_i=12; "the method should read the class's window but gave "+String($left_i))

// A window at the origin is a rectangle, not an absence - the sentinel has to be
//   something no window can hold, or this would come back Null.
$pref_o.setWindow("Test_Fnd_Pref class origin"; {left: 0; top: 0; right: 0; bottom: 0})
$result_o:=$pref_o.getWindow("Test_Fnd_Pref class origin")
Fnd_Test_Assert($result_o#Null; "an all zero window is stored, so it should not read as absent")
Fnd_Test_Assert($result_o.right=0; "and its right should be 0, which gave "+String($result_o.right))

// remove reports what it did, as the method does.
Fnd_Test_Assert($pref_o.remove("Test_Fnd_Pref class text value"); "remove should report dropping one")
Fnd_Test_Assert($pref_o.getText("Test_Fnd_Pref class text value")=""; "and it should be gone")
Fnd_Test_Assert(Not($pref_o.remove("Test_Fnd_Pref class text value")); "and removing it again should report nothing")

Fnd_Test_Assert($pref_o.remove("Test_Fnd_Pref class labelled"; "Test_Fnd_Pref Site"); "a labelled preference should be removable through the class")

// Instances are interchangeable, the state being in Storage rather than on them.
Fnd_Test_Assert(cs.pref.new().getText("Test_Fnd_Pref class sees methods")="through the methods"; "a second instance should see the same state")

// save() is not driven here: it writes the real preferences file and flushes
//   every modified preference to [Fnd_Pref] under the current user, which is
//   more than this method should do to a developer's data file.

//MARK:- every write marks the entry modified

// Fnd_Pref_SetValue has no modified flag: an entry is marked modified whichever
//   path writes it, load or edit, as it has been since 2003. Fnd_Pref_Local
//   scope makes the quit sweep issue a delete rather than a write, so the sweep
//   is idempotent and the distinction never mattered.
Fnd_Pref_SetValue("Test_Fnd_Pref loaded not edited"; Is text; "from a load"; Fnd_Pref_Local)

$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref loaded not edited"]
Fnd_Test_Assert(Bool($entry_o.modified); "a write should arrive modified whatever wrote it")

//MARK:- the editor's rows carry a clean edited flag

$rows_c:=Fnd_Pref_EditorRows(1)  // Local, which is where the preference above was written

Fnd_Test_Assert($rows_c.length>0; "the editor rows should not be empty here")
Fnd_Test_Assert($rows_c.query("edited = :1"; True).length=0; "and none of them should arrive already edited")
Fnd_Test_Assert($rows_c.query("name = :1"; "Test_Fnd_Pref loaded not edited").length=1; "and the load-path preference should be among them")

//MARK:- preference names ignore case

// Keyed on the lower-cased name, with the spelling last written kept in "name".
Fnd_Pref_SetText("Test_Fnd_Pref Case Name"; "one")

$result_t:=Fnd_Pref_GetText("test_fnd_pref CASE name")
Fnd_Test_Assert($result_t="one"; "a preference should be found under another spelling but gave \""+$result_t+"\"")

$rows_c:=OB Entries(Storage.Fnd.Pref.preferences).query("key = :1"; "test_fnd_pref case name")
Fnd_Test_Assert($rows_c.length=1; "there should be one entry for the name but there are "+String($rows_c.length))
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref case name"]
Fnd_Test_Assert(Compare strings(String($entry_o.name); "Test_Fnd_Pref Case Name"; sk char codes)=0; "the entry should keep the spelling written but keeps \""+String($entry_o.name)+"\"")

Fnd_Pref_SetText("TEST_FND_PREF CASE NAME"; "two")

$rows_c:=OB Entries(Storage.Fnd.Pref.preferences).query("key = :1"; "test_fnd_pref case name")
Fnd_Test_Assert($rows_c.length=1; "a second spelling should replace the entry but there are "+String($rows_c.length))
$entry_o:=Storage.Fnd.Pref.preferences["test_fnd_pref case name"]
Fnd_Test_Assert(Compare strings(String($entry_o.name); "TEST_FND_PREF CASE NAME"; sk char codes)=0; "the entry should take the new spelling but holds \""+String($entry_o.name)+"\"")
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref Case Name")
Fnd_Test_Assert($result_t="two"; "the new value should be found under the first spelling but gave \""+$result_t+"\"")

// Saved under the spelling last written, and read back under either.
Fnd_Pref_SaveLocalPrefs
$contents_o:=JSON Parse(Document to text($path_t; "UTF-8"))
Fnd_Test_Assert($contents_o.preferences["TEST_FND_PREF CASE NAME"]#Null; "the file should be keyed by the original spelling")
Fnd_Test_Assert($contents_o.preferences["Test_Fnd_Pref Case Name"]=Null; "and should not hold the earlier spelling")

Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 

Fnd_Pref_LoadLocalPrefs
$result_t:=Fnd_Pref_GetText("Test_Fnd_Pref Case Name")
Fnd_Test_Assert($result_t="two"; "the file should give the value under one spelling but gave \""+$result_t+"\"")
$result_t:=Fnd_Pref_GetText("TEST_FND_PREF CASE NAME")
Fnd_Test_Assert($result_t="two"; "and under the other but gave \""+$result_t+"\"")

Fnd_Test_Assert(Fnd_Pref_Remove("test_fnd_pref case name"); "removing under another spelling should find it")
Fnd_Test_Assert(Storage.Fnd.Pref.preferences["test_fnd_pref case name"]=Null; "and the entry should be gone")

// A file that already holds two spellings of one name loads as one entry.
$entry_o:=New object("type"; Is text; "value"; "Home_Printer")
$result_o:=New object("type"; Is text; "value"; "")
$default_o:=New object("type"; Is text; "value"; "Work_Printer")

// Real value first, empty second.
$contents_o:=New object("format"; Fnd_Pref_FileFormat; "preferences"; New object)
$contents_o.preferences["Test_Fnd_Pref Dup"]:=$entry_o
$contents_o.preferences["test_fnd_pref dup"]:=$result_o
TEXT TO DOCUMENT($path_t; JSON Stringify($contents_o; *); "UTF-8"; Document with LF)
Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 
Fnd_Pref_LoadLocalPrefs
$rows_c:=OB Entries(Storage.Fnd.Pref.preferences).query("key = :1"; "test_fnd_pref dup")
Fnd_Test_Assert($rows_c.length=1; "a duplicate pair should load as one entry but loads as "+String($rows_c.length))
Fnd_Test_Assert(Fnd_Pref_GetText("test_fnd_pref dup")="Home_Printer"; "the real value should win when first")
Fnd_Test_Assert(Compare strings(String(Storage.Fnd.Pref.preferences["test_fnd_pref dup"].name); "Test_Fnd_Pref Dup"; sk char codes)=0; "and bring its spelling")

// Empty first, real value second.
$contents_o:=New object("format"; Fnd_Pref_FileFormat; "preferences"; New object)
$contents_o.preferences["test_fnd_pref dup"]:=$result_o
$contents_o.preferences["Test_Fnd_Pref Dup"]:=$entry_o
TEXT TO DOCUMENT($path_t; JSON Stringify($contents_o; *); "UTF-8"; Document with LF)
Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 
Fnd_Pref_LoadLocalPrefs
$rows_c:=OB Entries(Storage.Fnd.Pref.preferences).query("key = :1"; "test_fnd_pref dup")
Fnd_Test_Assert($rows_c.length=1; "a duplicate pair in the other order should load as one entry but loads as "+String($rows_c.length))
Fnd_Test_Assert(Fnd_Pref_GetText("test_fnd_pref dup")="Home_Printer"; "the real value should win when second")
Fnd_Test_Assert(Compare strings(String(Storage.Fnd.Pref.preferences["test_fnd_pref dup"].name); "Test_Fnd_Pref Dup"; sk char codes)=0; "and bring its spelling")

// Two real values: the first in the file wins.
$contents_o:=New object("format"; Fnd_Pref_FileFormat; "preferences"; New object)
$contents_o.preferences["test_fnd_pref dup"]:=$default_o
$contents_o.preferences["Test_Fnd_Pref Dup"]:=$entry_o
TEXT TO DOCUMENT($path_t; JSON Stringify($contents_o; *); "UTF-8"; Document with LF)
Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 
Fnd_Pref_LoadLocalPrefs
$rows_c:=OB Entries(Storage.Fnd.Pref.preferences).query("key = :1"; "test_fnd_pref dup")
Fnd_Test_Assert($rows_c.length=1; "two real values should load as one entry but load as "+String($rows_c.length))
Fnd_Test_Assert(Fnd_Pref_GetText("test_fnd_pref dup")="Work_Printer"; "the first in the file should win")
Fnd_Test_Assert(Compare strings(String(Storage.Fnd.Pref.preferences["test_fnd_pref dup"].name); "test_fnd_pref dup"; sk char codes)=0; "and keep its spelling")

//MARK:- putting the state back

// The rows first, while the class is still the easiest way to reach them.
$selection_es:=ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref @")
$selection_es.drop()

$selection_es:=ds.Fnd_Pref.query("Owner = :1"; "Test_Fnd_Pref @")
$selection_es.drop()

$selection_es:=ds.Fnd_Pref.query("Name = :1"; "Test_Fnd_Pref @")
Fnd_Test_Assert($selection_es.length=0; "the test rows should have been dropped but "+String($selection_es.length)+" remain")

// Then the arrays, back to the snapshot taken before any of this ran.
Use (Storage.Fnd.Pref)
	Storage.Fnd.Pref.preferences:=New shared object
End use 

Use (Storage.Fnd.Pref.preferences)
	
	For each ($name_t; $snapshot_o)
		Storage.Fnd.Pref.preferences[$name_t]:=New shared object(\
			"name"; $snapshot_o[$name_t].name; \
			"type"; $snapshot_o[$name_t].type; \
			"value"; $snapshot_o[$name_t].value; \
			"scope"; $snapshot_o[$name_t].scope; \
			"modified"; $snapshot_o[$name_t].modified)
	End for each 
	
End use 

// And both files, which this method wrote whether or not there were any before.
If ($prefsFileExisted_b)
	TEXT TO DOCUMENT($path_t; $prefsText_t)
	
Else 
	If (Test path name($path_t)=Is a document)
		DELETE DOCUMENT($path_t)
	End if 
	
End if 

If ($legacyFileExisted_b)
	TEXT TO DOCUMENT($legacyPath_t; $legacyText_t)
	
Else 
	If (Test path name($legacyPath_t)=Is a document)
		DELETE DOCUMENT($legacyPath_t)
	End if 
	
End if 

Fnd_Test_Assert(OB Keys(Storage.Fnd.Pref.preferences).length=OB Keys($snapshot_o).length; "the arrays should be back to "+String(OB Keys($snapshot_o).length)+" entries but hold "+String(OB Keys(Storage.Fnd.Pref.preferences).length))

//MARK:- done

Fnd_Test_End
