//%attributes = {"invisible":true,"folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_GeneratorApply

// Writes the generator dialog's controls back to the stored settings. Called on
//   OK only, so cancelling the dialog changes nothing. It reads the Form
//   object, so it is of no use outside the dialog.

// The dialog offers one length rather than a range, so both bounds come out the
// same. The range is still there for a caller that wants it, through
// Fnd_Pswd_MinLength and Fnd_Pswd_MaxLength or the options object.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

// The dialog only edits these for a random password, so leave them alone when
//   it was showing one of the other types. index is zero based.
If (Num(Form.type.index)=0)

	Fnd_Pswd_UseUppercase(Bool(Form.useUppercase))
	Fnd_Pswd_UseLowercase(Bool(Form.useLowercase))
	Fnd_Pswd_UseNumbers(Bool(Form.useNumbers))
	Fnd_Pswd_UseSymbols(Bool(Form.useSymbols))

	Fnd_Pswd_CustomCharacters((Bool(Form.useCustom)) ? String(Form.customCharacters) : "")
	Fnd_Pswd_ExcludeCharacters((Bool(Form.useExcluded)) ? String(Form.excludedCharacters) : "")

End if

// The maximum goes first: each setter carries the other with it, so setting the
//   minimum first would push the maximum up before the maximum's own limit had
//   been applied.
Fnd_Pswd_MaxLength(Num(Form.length))
Fnd_Pswd_MinLength(Num(Form.length))
