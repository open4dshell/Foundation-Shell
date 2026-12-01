//%attributes = {"invisible":true,"folder":"Fnd_Test","lang":"en"}
// ----------------------------------------------------
// Project Method: Test_Fnd_Pswd

// Unit tests for the Fnd_Pswd module — every method that can be driven without
// a form, in one place. Run from the IDE, or headlessly through
// Fnd_FCS_TestRunner.

// Generation is random, so most of what is asserted here is an invariant: the
// alphabet, the length bounds, the exclusions, that every character came from
// the set in force, and that every class in use is represented.

// The settings live in Storage and outlive the test, so it clears them at the
// top to get the documented defaults whatever an earlier run left behind, and
// puts them back at the end.

// Fnd_Pswd_BulletEntry and Fnd_Pswd_GeneratorDialog need a form and a keystroke,
// and are not driven here.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-13
// ----------------------------------------------------

var $result_t; $valid_t; $password_t; $character_t; $class_t : Text
var $char_i; $pass_i; $offenders_i; $shortest_i; $longest_i; $missing_i : Integer
var $settings_o; $strength_o : Object
var $classes_c : Collection
var $uuid_t : Text
var $pswd_o : cs.pswd

// Init only builds its object once, and Storage outlives the process, so a
//   second run in the same session would otherwise inherit the first run's
//   settings. This is what Fnd_Gen_Reset does for a module on Storage.
If (Storage.Fnd#Null)

	Use (Storage.Fnd)
		OB REMOVE(Storage.Fnd; "Pswd")
	End use

End if

If (Fnd#Null)
	OB REMOVE(Fnd; "Pswd")  // Per process, so no Use is needed.
End if

Fnd_Pswd_Init

//MARK:- module state

$result_t:=Fnd_Pswd_Info("version")
Fnd_Test_Assert($result_t="6.0"; "the version should be \"6.0\" but is \""+$result_t+"\"")

$result_t:=Fnd_Pswd_Info("name")
Fnd_Test_Assert($result_t="Foundation Passwords"; "the name should be \"Foundation Passwords\" but is \""+$result_t+"\"")

$result_t:=Fnd_Pswd_Info("something else")
Fnd_Test_Assert($result_t="Fnd_LabelNotRecognized"; "an unknown label should say so but gave \""+$result_t+"\"")

//MARK:- the defaults Fnd_Pswd_Init sets

Fnd_Test_Assert(Fnd_Pswd_UseUppercase; "uppercase should default on")
Fnd_Test_Assert(Fnd_Pswd_UseLowercase; "lowercase should default on")
Fnd_Test_Assert(Fnd_Pswd_UseNumbers; "numbers should default on")
Fnd_Test_Assert(Fnd_Pswd_UseSymbols; "symbols should now default on")

Fnd_Test_Assert(Fnd_Pswd_MinLength=12; "the minimum length should default to 12 but is "+String(Fnd_Pswd_MinLength))
Fnd_Test_Assert(Fnd_Pswd_MaxLength=24; "the maximum length should default to 24 but is "+String(Fnd_Pswd_MaxLength))

Fnd_Test_Assert(Fnd_Pswd_CustomCharacters=""; "custom characters should default empty but are \""+Fnd_Pswd_CustomCharacters+"\"")

// The list now spells out every character it removes. It used to read
//   "l I 1 O 0" and remove eight characters rather than five, because the
//   exclusion went through a case insensitive Replace string.
$result_t:=Fnd_Pswd_ExcludeCharacters
Fnd_Test_Assert($result_t="lLIi1Oo0 "; "the excluded characters should be \"lLIi1Oo0 \" but are \""+$result_t+"\"")

Fnd_Test_Assert(Storage.Fnd.Pswd.bulletCharacter=Fnd_Pswd_BulletCharacter; "the bullet character should come from the constant")

//MARK:- Generate UUID is the entropy source, and it should be a v4

// 4D 20 R10 and later can be asked for a version; before that the command has
//   no parameter and is always v4. Either way the draw only uses characters 18
//   to 32, which are random in a v4 and a v7 alike — but a host on v7 is worth
//   knowing about, so it is asserted rather than assumed.
// The formula is built on first use, so draw once before reaching for it.
Fnd_Pswd_RandomBelow(2)

$uuid_t:=Uppercase(String(Fnd.Pswd.uuid.call()))
Fnd_Test_Assert(Length($uuid_t)=32; "a UUID should be 32 hex characters but is "+String(Length($uuid_t))+": "+$uuid_t)
Fnd_Test_Assert($uuid_t[[13]]="4"; "the version nibble should be 4 but is \""+$uuid_t[[13]]+"\" in "+$uuid_t)
Fnd_Test_Assert(Position($uuid_t[[17]]; "89AB"; *)>0; "the variant nibble should be 8, 9, A or B but is \""+$uuid_t[[17]]+"\"")

//MARK:- Fnd_Pswd_RandomBelow

$offenders_i:=0
$shortest_i:=9999
$longest_i:=-1

For ($pass_i; 1; 300)
	$char_i:=Fnd_Pswd_RandomBelow(10)

	If (($char_i<0) | ($char_i>9))
		$offenders_i:=$offenders_i+1
	End if

	If ($char_i<$shortest_i)
		$shortest_i:=$char_i
	End if

	If ($char_i>$longest_i)
		$longest_i:=$char_i
	End if

End for

Fnd_Test_Assert($offenders_i=0; "every draw below 10 should be 0 to 9, and "+String($offenders_i)+" were not")
Fnd_Test_Assert($shortest_i=0; "300 draws below 10 should reach 0 but the lowest was "+String($shortest_i))
Fnd_Test_Assert($longest_i=9; "300 draws below 10 should reach 9 but the highest was "+String($longest_i))

Fnd_Test_Assert(Fnd_Pswd_RandomBelow(1)=0; "a bound of 1 leaves only 0")
Fnd_Test_Assert(Fnd_Pswd_RandomBelow(0)=0; "a bound of 0 should not divide by zero")

//MARK:- the setters return the new value

Fnd_Test_Assert(Not(Fnd_Pswd_UseUppercase(False)); "setting uppercase off should return False")
Fnd_Test_Assert(Not(Fnd_Pswd_UseUppercase); "reading it back should still be False")
Fnd_Test_Assert(Fnd_Pswd_UseUppercase(True); "setting uppercase on should return True")

Fnd_Test_Assert(Not(Fnd_Pswd_UseLowercase(False)); "setting lowercase off should return False")
Fnd_Test_Assert(Fnd_Pswd_UseLowercase(True); "setting lowercase on should return True")

Fnd_Test_Assert(Not(Fnd_Pswd_UseNumbers(False)); "setting numbers off should return False")
Fnd_Test_Assert(Fnd_Pswd_UseNumbers(True); "setting numbers on should return True")

Fnd_Test_Assert(Not(Fnd_Pswd_UseSymbols(False)); "setting symbols off should return False")
Fnd_Test_Assert(Fnd_Pswd_UseSymbols(True); "setting symbols on should return True")

//MARK:- the length settings keep each other in order

// Each still clamps against its own limit, as it always did.
Fnd_Test_Assert(Fnd_Pswd_MinLength(2)=4; "a minimum below the limit of 4 should be raised to 4 but gave "+String(Fnd_Pswd_MinLength))
Fnd_Test_Assert(Fnd_Pswd_MinLength(2; 1)=2; "a minimum of 2 with a limit of 1 should be kept but gave "+String(Fnd_Pswd_MinLength))
Fnd_Test_Assert(Fnd_Pswd_MaxLength(100)=64; "a maximum above the limit of 64 should be lowered but gave "+String(Fnd_Pswd_MaxLength))

// And now they clamp against each other, which only the dialog used to do.
Fnd_Pswd_MinLength(8; 4)
Fnd_Pswd_MaxLength(5)
Fnd_Test_Assert(Fnd_Pswd_MinLength=5; "lowering the maximum below the minimum should bring the minimum down, and left it at "+String(Fnd_Pswd_MinLength))

Fnd_Pswd_MaxLength(10)
Fnd_Pswd_MinLength(20)
Fnd_Test_Assert(Fnd_Pswd_MaxLength=20; "raising the minimum above the maximum should carry the maximum up, and left it at "+String(Fnd_Pswd_MaxLength))

Fnd_Pswd_MinLength(12; 4)
Fnd_Pswd_MaxLength(24; 64)

//MARK:- Fnd_Pswd_CustomCharacters and Fnd_Pswd_ExcludeCharacters

Fnd_Test_Assert(Fnd_Pswd_CustomCharacters("XYZ")="XYZ"; "setting custom characters should return them")
Fnd_Test_Assert(Fnd_Pswd_CustomCharacters="XYZ"; "reading them back should give the same")

// Reading no longer writes, so two reads in a row give the same answer even
//   when the flag and the string disagree.
Fnd_Test_Assert(Fnd_Pswd_CustomCharacters=Fnd_Pswd_CustomCharacters; "two reads should agree")
Fnd_Test_Assert(Fnd_Pswd_CustomCharacters("")=""; "setting them empty should return empty")

Fnd_Test_Assert(Fnd_Pswd_ExcludeCharacters("QW")="QW"; "setting excluded characters should return them")
Fnd_Test_Assert(Fnd_Pswd_ExcludeCharacters="QW"; "reading them back should give the same")

//MARK:- Fnd_Pswd_GetValidCharacters, one class at a time

Fnd_Pswd_UseUppercase(False)
Fnd_Pswd_UseLowercase(False)
Fnd_Pswd_UseNumbers(False)
Fnd_Pswd_UseSymbols(False)
Fnd_Pswd_CustomCharacters("")
Fnd_Pswd_ExcludeCharacters("")

Fnd_Test_Assert(Fnd_Pswd_GetValidCharacters=""; "with every class off the valid set should be empty")

Fnd_Pswd_UseUppercase(True)
Fnd_Test_Assert(Fnd_Pswd_GetValidCharacters="ABCDEFGHIJKLMNOPQRSTUVWXYZ"; "uppercase alone should be the 26 capitals")

Fnd_Pswd_UseUppercase(False)
Fnd_Pswd_UseNumbers(True)
Fnd_Test_Assert(Fnd_Pswd_GetValidCharacters="0123456789"; "numbers alone should be the ten digits")

Fnd_Pswd_UseNumbers(False)
Fnd_Pswd_UseSymbols(True)
$valid_t:=Fnd_Pswd_GetValidCharacters
Fnd_Test_Assert(Length($valid_t)=20; "symbols alone should be 20 characters but is "+String(Length($valid_t))+": \""+$valid_t+"\"")
Fnd_Test_Assert(Position("\\"; $valid_t; *)>0; "the symbol set should hold a single backslash")

Fnd_Pswd_UseSymbols(False)

//MARK:- the exclusion is exact

// This is the defect the redesign fixes. Excluding "a" used to take "A" too,
//   because Replace string matches case insensitively unless passed *.
Fnd_Pswd_CustomCharacters("aAbB")
Fnd_Pswd_ExcludeCharacters("a")

$valid_t:=Fnd_Pswd_GetValidCharacters
Fnd_Test_Assert($valid_t="AbB"; "excluding \"a\" should leave \"AbB\" and gave \""+$valid_t+"\"")

// A space is excluded like any other character, which is why one sits at the
//   end of the shipped list.
Fnd_Pswd_CustomCharacters("a b")
Fnd_Pswd_ExcludeCharacters(" ")
Fnd_Test_Assert(Fnd_Pswd_GetValidCharacters="ab"; "a space in the exclusion list should strip the space")

//MARK:- Fnd_Pswd_GetValidCharacters, the shipped defaults

Fnd_Pswd_CustomCharacters("")
Fnd_Pswd_UseUppercase(True)
Fnd_Pswd_UseLowercase(True)
Fnd_Pswd_UseNumbers(True)
Fnd_Pswd_UseSymbols(True)
Fnd_Pswd_ExcludeCharacters("lLIi1Oo0 ")

$valid_t:=Fnd_Pswd_GetValidCharacters

// 26 + 26 + 10 + 20 is 82, less the eight of the nine listed characters that
//   appear in it — the space does not — leaving 74.
Fnd_Test_Assert(Length($valid_t)=74; "the default alphabet should be 74 characters but is "+String(Length($valid_t))+": \""+$valid_t+"\"")

Fnd_Test_Assert(Position("l"; $valid_t; *)=0; "lowercase l should be excluded")
Fnd_Test_Assert(Position("L"; $valid_t; *)=0; "uppercase L should be excluded")
Fnd_Test_Assert(Position("O"; $valid_t; *)=0; "uppercase O should be excluded")
Fnd_Test_Assert(Position("o"; $valid_t; *)=0; "lowercase o should be excluded")
Fnd_Test_Assert(Position("k"; $valid_t; *)>0; "a character not on the list should survive")

//MARK:- the options object does not touch the stored settings

$settings_o:=Fnd_Pswd_Settings({useSymbols: False; minLength: 5})
Fnd_Test_Assert(Not(Bool($settings_o.useSymbols)); "the override should be visible in the merged settings")
Fnd_Test_Assert(Fnd_Pswd_UseSymbols; "the stored setting should be untouched by the override")
Fnd_Test_Assert(Fnd_Pswd_MinLength=12; "the stored minimum should be untouched by the override")

// length is shorthand for setting both bounds.
$settings_o:=Fnd_Pswd_Settings({length: 16})
Fnd_Test_Assert(Num($settings_o.minLength)=16; "length should set the minimum")
Fnd_Test_Assert(Num($settings_o.maxLength)=16; "length should set the maximum")

Fnd_Test_Assert(Length(Fnd_Pswd_GetValidCharacters({useSymbols: False}))=54; "dropping symbols for one call should give 54 characters but gave "+String(Length(Fnd_Pswd_GetValidCharacters({useSymbols: False}))))
Fnd_Test_Assert(Length(Fnd_Pswd_GetValidCharacters)=74; "and should leave the stored alphabet at 74")

//MARK:- Fnd_Pswd_GeneratePassword

$valid_t:=Fnd_Pswd_GetValidCharacters
$classes_c:=Fnd_Pswd_ClassCharacters(Fnd_Pswd_Settings)

$offenders_i:=0
$missing_i:=0
$shortest_i:=9999
$longest_i:=0

For ($pass_i; 1; 200)

	$password_t:=Fnd_Pswd_GeneratePassword

	If (Length($password_t)<$shortest_i)
		$shortest_i:=Length($password_t)
	End if

	If (Length($password_t)>$longest_i)
		$longest_i:=Length($password_t)
	End if

	For ($char_i; 1; Length($password_t))
		$character_t:=$password_t[[$char_i]]

		If (Position($character_t; $valid_t; *)=0)
			$offenders_i:=$offenders_i+1
		End if

	End for

	// Every class in use has to appear, which is the point of requireEachClass.
	For each ($class_t; $classes_c)
		$character_t:=""

		For ($char_i; 1; Length($password_t))

			If (Position($password_t[[$char_i]]; $class_t; *)>0)
				$character_t:="found"
				$char_i:=Length($password_t)
			End if

		End for

		If ($character_t="")
			$missing_i:=$missing_i+1
		End if

	End for each

End for

Fnd_Test_Assert($offenders_i=0; "every character should come from the valid set, and "+String($offenders_i)+" did not")
Fnd_Test_Assert($missing_i=0; "every class in use should appear in every password, and "+String($missing_i)+" class slots were empty across 200")
Fnd_Test_Assert($shortest_i>=12; "no password should be shorter than 12 but one was "+String($shortest_i))
Fnd_Test_Assert($longest_i<=24; "no password should be longer than 24 but one was "+String($longest_i))
Fnd_Test_Assert($shortest_i=12; "the shortest of 200 should reach the minimum of 12 but is "+String($shortest_i))
Fnd_Test_Assert($longest_i=24; "the longest of 200 should reach the maximum of 24 but is "+String($longest_i))

// A single allowed length gives that length every time.
$offenders_i:=0

For ($pass_i; 1; 50)

	If (Length(Fnd_Pswd_GeneratePassword({length: 16}))#16)
		$offenders_i:=$offenders_i+1
	End if

End for

Fnd_Test_Assert($offenders_i=0; "a length of 16 should give 16 every time, and "+String($offenders_i)+" of 50 did not")

// requireEachClass can be turned off for the older behaviour.
$password_t:=Fnd_Pswd_GeneratePassword({requireEachClass: False; length: 20})
Fnd_Test_Assert(Length($password_t)=20; "turning the guarantee off should still honour the length")

// Nothing to draw from, so nothing to return.
Fnd_Test_Assert(Fnd_Pswd_GeneratePassword({useUppercase: False; useLowercase: False; useNumbers: False; useSymbols: False})=""; "an empty valid set should give an empty password")

//MARK:- Fnd_Pswd_GeneratePassword, the pronounceable type

$password_t:=Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePronounceable})

// Three groups of six joined by hyphens, which is the macOS shape and what the
//   default maximum of 24 allows.
Fnd_Test_Assert(Length($password_t)=20; "a pronounceable password should be 20 characters but is "+String(Length($password_t))+": \""+$password_t+"\"")
Fnd_Test_Assert(Split string($password_t; "-").length=3; "it should be three groups but is \""+$password_t+"\"")
Fnd_Test_Assert($password_t[[7]]="-"; "the first hyphen should be at 7 in \""+$password_t+"\"")
Fnd_Test_Assert($password_t[[14]]="-"; "the second hyphen should be at 14 in \""+$password_t+"\"")

$offenders_i:=0
$missing_i:=0

For ($pass_i; 1; 100)
	$password_t:=Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePronounceable})

	// Exactly one digit and exactly one capital, as the macOS format has.
	$char_i:=0
	$shortest_i:=0

	For ($longest_i; 1; Length($password_t))
		$character_t:=$password_t[[$longest_i]]

		If (Position($character_t; "0123456789"; *)>0)
			$char_i:=$char_i+1
		End if

		If (Position($character_t; "ABCDEFGHIJKLMNOPQRSTUVWXYZ"; *)>0)
			$shortest_i:=$shortest_i+1
		End if

	End for

	If ($char_i#1)
		$offenders_i:=$offenders_i+1
	End if

	If ($shortest_i#1)
		$missing_i:=$missing_i+1
	End if

End for

Fnd_Test_Assert($offenders_i=0; "every pronounceable password should hold exactly one digit, and "+String($offenders_i)+" of 100 did not")
Fnd_Test_Assert($missing_i=0; "every pronounceable password should hold exactly one capital, and "+String($missing_i)+" of 100 did not")

// A wider maximum buys more groups.
$password_t:=Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePronounceable; maxLength: 30})
Fnd_Test_Assert(Split string($password_t; "-").length=4; "a maximum of 30 should give four groups but gave \""+$password_t+"\"")

//MARK:- Fnd_Pswd_GeneratePassword, the PIN type

$offenders_i:=0

For ($pass_i; 1; 50)
	$password_t:=Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePIN; length: 6})

	If (Length($password_t)#6)
		$offenders_i:=$offenders_i+1
	End if

	For ($char_i; 1; Length($password_t))

		If (Position($password_t[[$char_i]]; "0123456789"; *)=0)
			$offenders_i:=$offenders_i+1
		End if

	End for

End for

Fnd_Test_Assert($offenders_i=0; "a PIN should be digits of the length asked for, and "+String($offenders_i)+" checks failed")

// The exclusion list does not apply to a PIN, so 0 and 1 stay available.
$valid_t:=""

For ($pass_i; 1; 200)
	$valid_t:=$valid_t+Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePIN; length: 8})
End for

Fnd_Test_Assert(Position("0"; $valid_t; *)>0; "a PIN should still be able to contain 0 despite the exclusion list")
Fnd_Test_Assert(Position("1"; $valid_t; *)>0; "a PIN should still be able to contain 1 despite the exclusion list")

//MARK:- Fnd_Pswd_Strength

$strength_o:=Fnd_Pswd_Strength("")
Fnd_Test_Assert($strength_o.bits=0; "an empty password should be 0 bits")
Fnd_Test_Assert($strength_o.rating=0; "an empty password should rate 0")

$strength_o:=Fnd_Pswd_Strength("abc")
Fnd_Test_Assert($strength_o.poolSize=26; "lowercase only should be a pool of 26 but is "+String($strength_o.poolSize))
Fnd_Test_Assert(($strength_o.bits>14) & ($strength_o.bits<15); "three lowercase letters should be about 14.1 bits but is "+String($strength_o.bits))
Fnd_Test_Assert($strength_o.rating=0; "three letters should rate very weak")

$strength_o:=Fnd_Pswd_Strength("Tr0ub4dor&3")
Fnd_Test_Assert($strength_o.poolSize=95; "all four classes should be a pool of 95 but is "+String($strength_o.poolSize))
Fnd_Test_Assert($strength_o.length=11; "the length should be 11 but is "+String($strength_o.length))
Fnd_Test_Assert(($strength_o.bits>70) & ($strength_o.bits<75); "it should be about 72 bits but is "+String($strength_o.bits))
Fnd_Test_Assert($strength_o.rating=3; "it should rate strong but rates "+String($strength_o.rating))

// The module's own default output should land in the top band.
$strength_o:=Fnd_Pswd_Strength(Fnd_Pswd_GeneratePassword({length: 24}))
Fnd_Test_Assert($strength_o.rating=4; "a 24 character default password should rate very strong but rates "+String($strength_o.rating)+" at "+String($strength_o.bits)+" bits")

// Told what it is looking at, it counts the shape rather than the characters.
//   Left to the characters alone a pronounceable password reads as 131 bits,
//   the same as a 20 character random one, which it is nothing like.
$password_t:=Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePronounceable})

$strength_o:=Fnd_Pswd_Strength($password_t)
Fnd_Test_Assert(($strength_o.bits>130) & ($strength_o.bits<133); "read as characters alone it should be about 131 bits but is "+String($strength_o.bits))

$strength_o:=Fnd_Pswd_Strength($password_t; {type: Fnd_Pswd_TypePronounceable})
Fnd_Test_Assert(($strength_o.bits>78) & ($strength_o.bits<80); "read as a syllable form it should be about 79 bits but is "+String($strength_o.bits))
Fnd_Test_Assert($strength_o.rating=3; "which rates strong rather than very strong, and rates "+String($strength_o.rating))

//MARK:- the class store route

// A host reaches these as cs.fnd.pswd; inside the component the namespace does
//   not apply, so it is cs.pswd. Every function delegates to the method of the
//   same behaviour, and this section is what says the two routes agree.

$pswd_o:=cs.pswd.new()

Fnd_Test_Assert($pswd_o#Null; "cs.pswd.new() should return an instance")
Fnd_Test_Assert($pswd_o.info("name")=Fnd_Pswd_Info("name"); "info should agree with the method")

Fnd_Test_Assert(Length($pswd_o.validCharacters())=74; "validCharacters should agree with the method")
Fnd_Test_Assert(Length($pswd_o.validCharacters({useSymbols: False}))=54; "validCharacters should pass the options through")

Fnd_Test_Assert(Length($pswd_o.generate({length: 18}))=18; "generate should pass the options through")
Fnd_Test_Assert(Split string($pswd_o.generate({type: Fnd_Pswd_TypePronounceable}); "-").length=3; "generate should reach the pronounceable type")

$strength_o:=$pswd_o.strength("Tr0ub4dor&3")
Fnd_Test_Assert($strength_o.rating=3; "strength should agree with the method")

$password_t:=$pswd_o.generate({type: Fnd_Pswd_TypePronounceable})
$strength_o:=$pswd_o.strength($password_t; {type: Fnd_Pswd_TypePronounceable})
Fnd_Test_Assert(($strength_o.bits>78) & ($strength_o.bits<80); "strength should pass the type through but gave "+String($strength_o.bits))

// The setters reach the same stored settings as the methods.
Fnd_Test_Assert($pswd_o.useSymbols()=Fnd_Pswd_UseSymbols; "useSymbols should read what the method reads")
Fnd_Test_Assert(Not($pswd_o.useSymbols(False)); "useSymbols should set through the class")
Fnd_Test_Assert(Not(Fnd_Pswd_UseSymbols); "and the method should see it")
Fnd_Test_Assert($pswd_o.useSymbols(True); "and set it back")

Fnd_Test_Assert($pswd_o.minLength()=Fnd_Pswd_MinLength; "minLength should read what the method reads")
Fnd_Test_Assert($pswd_o.maxLength()=Fnd_Pswd_MaxLength; "maxLength should read what the method reads")
Fnd_Test_Assert($pswd_o.excludeCharacters()=Fnd_Pswd_ExcludeCharacters; "excludeCharacters should read what the method reads")

//MARK:- Fnd_Pswd_Localize

Fnd_Pswd_Localize

$result_t:=Fnd_Gen_GetString("Fnd_Pswd"; "WindowTitle")
Fnd_Test_Assert($result_t#""; "the localized window title should not be empty")

//MARK:- put the defaults back

Fnd_Pswd_UseUppercase(True)
Fnd_Pswd_UseLowercase(True)
Fnd_Pswd_UseNumbers(True)
Fnd_Pswd_UseSymbols(True)
Fnd_Pswd_CustomCharacters("")
Fnd_Pswd_ExcludeCharacters("lLIi1Oo0 ")
Fnd_Pswd_MaxLength(24; 64)
Fnd_Pswd_MinLength(12; 4)

Fnd_Test_Assert(Fnd_Pswd_MinLength=12; "the minimum should be back to 12 but is "+String(Fnd_Pswd_MinLength))
Fnd_Test_Assert(Fnd_Pswd_MaxLength=24; "the maximum should be back to 24 but is "+String(Fnd_Pswd_MaxLength))
Fnd_Test_Assert(Length(Fnd_Pswd_GetValidCharacters)=74; "the default alphabet should be back to 74 characters but is "+String(Length(Fnd_Pswd_GetValidCharacters)))

//MARK:- done

Fnd_Test_End
