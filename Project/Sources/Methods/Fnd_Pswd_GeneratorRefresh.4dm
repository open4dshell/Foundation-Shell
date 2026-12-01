//%attributes = {"invisible":true,"folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_GeneratorRefresh

// Generates a password from whatever the generator dialog's controls currently
//   say, and updates the password and strength lines. Called by the dialog on
//   every change; it reads the Form object, so it is of no use outside one.

// Nothing here reads or writes the stored settings — the options object carries
// the dialog's state straight to the generator, so opening the dialog and
// cancelling leaves the module exactly as it was.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

var $options_o; $strength_o; $settings_o : Object
var $type_t; $rating_t : Text
var $isRandom_b : Boolean

// The length is typed rather than picked from a menu, so it is held to the
//   limits here rather than trusted. The old dialog could not go wrong because
//   its two pop-ups only offered what was allowed.
$settings_o:=Fnd_Pswd_Settings

If (Num(Form.length)<Num($settings_o.minLengthLimit))
	Form.length:=Num($settings_o.minLengthLimit)
End if

If (Num(Form.length)>Num($settings_o.maxLengthLimit))
	Form.length:=Num($settings_o.maxLengthLimit)
End if

// index is zero based, in the order the values were built at On Load.
Case of
	: (Num(Form.type.index)=1)
		$type_t:=Fnd_Pswd_TypePronounceable

	: (Num(Form.type.index)=2)
		$type_t:=Fnd_Pswd_TypePIN

	Else
		$type_t:=Fnd_Pswd_TypeRandom

End case

$isRandom_b:=($type_t=Fnd_Pswd_TypeRandom)

$options_o:=New object("type"; $type_t)

// A pronounceable password takes its group count from the maximum, and a PIN
//   and a random password both take the length as given.
If ($isRandom_b) | ($type_t=Fnd_Pswd_TypePIN)
	$options_o.length:=Num(Form.length)

Else
	$options_o.maxLength:=Num(Form.length)

End if

If ($isRandom_b)
	$options_o.useUppercase:=Bool(Form.useUppercase)
	$options_o.useLowercase:=Bool(Form.useLowercase)
	$options_o.useNumbers:=Bool(Form.useNumbers)
	$options_o.useSymbols:=Bool(Form.useSymbols)
	$options_o.customCharacters:=(Bool(Form.useCustom)) ? String(Form.customCharacters) : ""
	$options_o.excludedCharacters:=(Bool(Form.useExcluded)) ? String(Form.excludedCharacters) : ""

End if

Form.password:=Fnd_Pswd_GeneratePassword($options_o)

// The type goes to Fnd_Pswd_Strength as well, or a pronounceable password would
//   be read on its characters alone and reported at nearly twice its worth.
$strength_o:=Fnd_Pswd_Strength(String(Form.password); New object("type"; $type_t))

If (Form.password="")
	Form.strengthLabel:=""

Else
	$rating_t:=Fnd_Gen_GetString("Fnd_Pswd"; "Strength"+String($strength_o.rating))
	Form.strengthLabel:=$rating_t+"  —  "+String($strength_o.bits)+" "+Fnd_Gen_GetString("Fnd_Pswd"; "Bits")

End if

// The character classes only mean anything to a random password. Objects are
//   addressed by name, there being no variable to pass.
OBJECT SET ENABLED(*; "check_uppercase"; $isRandom_b)
OBJECT SET ENABLED(*; "check_lowercase"; $isRandom_b)
OBJECT SET ENABLED(*; "check_numbers"; $isRandom_b)
OBJECT SET ENABLED(*; "check_symbols"; $isRandom_b)
OBJECT SET ENABLED(*; "check_custom"; $isRandom_b)
OBJECT SET ENABLED(*; "check_exclude"; $isRandom_b)

OBJECT SET ENTERABLE(*; "input_custom"; $isRandom_b & Bool(Form.useCustom))
OBJECT SET ENTERABLE(*; "input_exclude"; $isRandom_b & Bool(Form.useExcluded))

// Nothing to copy or accept when no class is left switched on.
OBJECT SET ENABLED(*; "btn_copy"; (Form.password#""))
OBJECT SET ENABLED(*; "btn_ok"; (Form.password#""))
