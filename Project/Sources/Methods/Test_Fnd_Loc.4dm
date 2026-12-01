//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Loc

// Unit tests for the string cache Fnd_Loc keeps on Storage.Fnd.Loc: a module's
//   strings set through Fnd_Loc_SetLocalizationStrings, read back through
//   Fnd_Loc_GetString with its parameter substitution and case-insensitive
//   lookups, and the language code. The test module is its own, so no host list
//   is needed.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-10
// ----------------------------------------------------

var $result_t; $language_t : Text

ARRAY TEXT($codes_at; 0)
ARRAY TEXT($strings_at; 0)

Fnd_Loc_Init

//MARK:- Storage.Fnd.Loc exists
Fnd_Test_Assert(Storage.Fnd.Loc#Null; "Storage.Fnd.Loc should exist after Fnd_Loc_Init")
Fnd_Test_Assert(Value type(Storage.Fnd.Loc.modules)=Is object; "Storage.Fnd.Loc.modules should be the string cache")
$language_t:=Fnd_Loc_LanguageCode
Fnd_Test_Assert(Length($language_t)=2; "the language code should be two letters but is \""+$language_t+"\"")
Fnd_Test_Assert(String(Storage.Fnd.Loc.currentLanguage)=$language_t; "Storage.Fnd.Loc.currentLanguage should hold the code Fnd_Loc_LanguageCode answers")
Fnd_Test_Assert(Fnd_Loc_Info("language")=$language_t; "Fnd_Loc_Info(\"language\") should answer the same code")

//MARK:- a module's strings, set then read
APPEND TO ARRAY($codes_at; "  ` Greetings")  // A group line, as the lists have.
APPEND TO ARRAY($strings_at; "  ` Greetings")
APPEND TO ARRAY($codes_at; "Hello")
APPEND TO ARRAY($strings_at; "Hello, world")
APPEND TO ARRAY($codes_at; "Welcome")
APPEND TO ARRAY($strings_at; "Welcome, <<1>>, to <<2>>")
APPEND TO ARRAY($codes_at; "Hello")  // A duplicate code: the first wins.
APPEND TO ARRAY($strings_at; "Not this one")

Fnd_Loc_SetLocalizationStrings("Test_Fnd_Loc"; ->$codes_at; ->$strings_at)

Fnd_Test_Assert(Storage.Fnd.Loc.modules["test_fnd_loc"]#Null; "the module should be cached under its lowercased name")
$result_t:=Fnd_Loc_GetString("Test_Fnd_Loc"; "Hello")
Fnd_Test_Assert($result_t="Hello, world"; "Hello should give Hello, world but gives \""+$result_t+"\"")
$result_t:=Fnd_Loc_GetString("TEST_FND_LOC"; "hello")
Fnd_Test_Assert($result_t="Hello, world"; "the lookup should ignore case but gives \""+$result_t+"\"")
$result_t:=Fnd_Loc_GetString("Test_Fnd_Loc"; "Welcome"; "Wayne"; "Foundation")
Fnd_Test_Assert($result_t="Welcome, Wayne, to Foundation"; "the parameters should replace <<1>> and <<2>> but give \""+$result_t+"\"")
Fnd_Test_Assert(Fnd_Loc_GetString("Test_Fnd_Loc"; "  ` Greetings")=""; "a group line should not be a lookup code")

//MARK:- replacing a module's strings
ARRAY TEXT($codes_at; 1)
ARRAY TEXT($strings_at; 1)
$codes_at{1}:="Hello"
$strings_at{1}:="Bonjour"
Fnd_Loc_SetLocalizationStrings("Test_Fnd_Loc"; ->$codes_at; ->$strings_at)
$result_t:=Fnd_Loc_GetString("Test_Fnd_Loc"; "Hello")
Fnd_Test_Assert($result_t="Bonjour"; "after setting again Hello should give Bonjour but gives \""+$result_t+"\"")
Fnd_Test_Assert(OB Keys(Storage.Fnd.Loc.modules["test_fnd_loc"]).length=1; "the module should now hold one code")

//MARK:- a code that is not there
// Fnd_Gen_BugAlert2 reports without blocking, so this is safe to run headlessly.
$result_t:=Fnd_Loc_GetString("Test_Fnd_Loc"; "NoSuchCode")
Fnd_Test_Assert($result_t=""; "an unknown code should give an empty string but gives \""+$result_t+"\"")

//MARK:- done
Fnd_Test_End
