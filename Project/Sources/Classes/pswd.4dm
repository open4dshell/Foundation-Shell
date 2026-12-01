/*  pswd
 Created by: Wayne Stewart (Claude Opus 5) (2026-08-14)
 ------------------
The Fnd_Pswd module as a class, so a host can reach it through the class store
instead of the method names.

Status: a first step, not a complete API. This class covers part of the
Fnd_Pswd module and shows the direction Foundation's code is taking; the
Fnd_Pswd_ methods remain the complete, supported interface, and more
functions will follow in later releases.

 In a host:         cs.fnd.pswd.new().generate({length: 16})
 Inside Foundation: cs.pswd.new().generate({length: 16})

The namespace is the "Component namespace in the class store" setting, which is
"fnd" here. It governs how the host sees these classes; inside the component
they are plain cs.<name>.

Design decisions and assumptions:
- Every function delegates to the Fnd_Pswd_ method of the same behaviour. The
  methods remain the implementation, so the class cannot drift from them and
  adds no behavioural risk.
- Stateless, so new() is cheap and instances are interchangeable. Module state
  lives in Storage.Fnd.Pswd, shared by both routes.
- generate() taking an options object is the one to reach for: it touches no
  shared state, so it is safe from a worker and from two processes at once.
  The setters below change the stored defaults and are not.
- 4D 20 LTS has no singletons, so a host instantiates: cs.fnd.pswd.new(). From
  21 a shared singleton would allow cs.fnd.pswd.me, and the functions below
  would not change.
*/

property version_t : Text
property name_t : Text

Class constructor
	This.version_t:="7.0"
	This.name_t:="Foundation Passwords"

	//MARK:- module

Function info($infoRequested_t : Text)->$result_t : Text
	// The module's own labels — "name" and "version".
	$result_t:=Fnd_Pswd_Info($infoRequested_t)

	//MARK:- generating

Function generate($options_o : Object)->$result_t : Text
	// Pass nothing for the stored settings, or an object to override them for
	//   this call only: {type; length; minLength; maxLength; useUppercase;
	//   useLowercase; useNumbers; useSymbols; customCharacters;
	//   excludedCharacters; requireEachClass}
	If (Count parameters>=1)
		$result_t:=Fnd_Pswd_GeneratePassword($options_o)

	Else
		$result_t:=Fnd_Pswd_GeneratePassword

	End if

Function validCharacters($options_o : Object)->$result_t : Text
	// The alphabet a generation would draw from, under the same options.
	If (Count parameters>=1)
		$result_t:=Fnd_Pswd_GetValidCharacters($options_o)

	Else
		$result_t:=Fnd_Pswd_GetValidCharacters

	End if

Function strength($password_t : Text; $options_o : Object)->$result_o : Object
	// { length ; poolSize ; bits ; rating }. Pass {type} when it is known, or a
	//   pronounceable password is weighed on its characters and overstated.
	If (Count parameters>=2)
		$result_o:=Fnd_Pswd_Strength($password_t; $options_o)

	Else
		$result_o:=Fnd_Pswd_Strength($password_t)

	End if

Function dialog()->$result_t : Text
	// Shows the generator dialog. Returns "" if it was cancelled.
	$result_t:=Fnd_Pswd_GeneratorDialog

	//MARK:- the stored settings

Function useUppercase($use_b : Boolean)->$result_b : Boolean
	// Reads the stored default, or sets it when passed a value.
	If (Count parameters>=1)
		$result_b:=Fnd_Pswd_UseUppercase($use_b)

	Else
		$result_b:=Fnd_Pswd_UseUppercase

	End if

Function useLowercase($use_b : Boolean)->$result_b : Boolean
	// Reads the stored default, or sets it when passed a value.
	If (Count parameters>=1)
		$result_b:=Fnd_Pswd_UseLowercase($use_b)

	Else
		$result_b:=Fnd_Pswd_UseLowercase

	End if

Function useNumbers($use_b : Boolean)->$result_b : Boolean
	// Reads the stored default, or sets it when passed a value.
	If (Count parameters>=1)
		$result_b:=Fnd_Pswd_UseNumbers($use_b)

	Else
		$result_b:=Fnd_Pswd_UseNumbers

	End if

Function useSymbols($use_b : Boolean)->$result_b : Boolean
	// Reads the stored default, or sets it when passed a value.
	If (Count parameters>=1)
		$result_b:=Fnd_Pswd_UseSymbols($use_b)

	Else
		$result_b:=Fnd_Pswd_UseSymbols

	End if

Function customCharacters($characters_t : Text)->$result_t : Text
	// Setting characters turns the custom set on; setting none turns it off.
	If (Count parameters>=1)
		$result_t:=Fnd_Pswd_CustomCharacters($characters_t)

	Else
		$result_t:=Fnd_Pswd_CustomCharacters

	End if

Function excludeCharacters($characters_t : Text)->$result_t : Text
	// Matched exactly, so excluding "o" leaves "O" alone.
	If (Count parameters>=1)
		$result_t:=Fnd_Pswd_ExcludeCharacters($characters_t)

	Else
		$result_t:=Fnd_Pswd_ExcludeCharacters

	End if

Function minLength($characters_i : Integer; $limit_i : Integer)->$result_i : Integer
	// Carries the maximum up with it rather than leaving the pair inverted.
	Case of
		: (Count parameters>=2)
			$result_i:=Fnd_Pswd_MinLength($characters_i; $limit_i)

		: (Count parameters>=1)
			$result_i:=Fnd_Pswd_MinLength($characters_i)

		Else
			$result_i:=Fnd_Pswd_MinLength

	End case

Function maxLength($characters_i : Integer; $limit_i : Integer)->$result_i : Integer
	// Carries the minimum down with it, the mirror of minLength.
	Case of
		: (Count parameters>=2)
			$result_i:=Fnd_Pswd_MaxLength($characters_i; $limit_i)

		: (Count parameters>=1)
			$result_i:=Fnd_Pswd_MaxLength($characters_i)

		Else
			$result_i:=Fnd_Pswd_MaxLength

	End case
