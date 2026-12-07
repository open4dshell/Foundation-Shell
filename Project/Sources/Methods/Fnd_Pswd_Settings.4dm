//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_Settings ({$options_v : Variant}) --> $settings_o : Object

// The settings a generation should run under: the module's stored settings,
//   with anything the caller passed laid over the top.

// The result is a plain copy, so nothing a caller passes can reach the shared
//   object. Call it with no parameter to read the stored settings as they are.

// Access: Private

// Parameters:
//   $options_v : Variant : An object of settings to override, or nothing (optional)

// Returns:
//   $settings_o : Object : The merged settings

// Created by Wayne Stewart (Claude) on 2026-08-14
// ----------------------------------------------------

#DECLARE($options_v : Variant)->$settings_o : Object

var $key_t : Text

Fnd_Pswd_Init

$settings_o:=OB Copy(Storage.Fnd.Pswd)

If ((Count parameters>=1) && (Value type($options_v)=Is object))

	For each ($key_t; $options_v)
		$settings_o[$key_t]:=$options_v[$key_t]
	End for each

	// Passing characters means wanting them used, which is how the setter
	//   methods have always behaved. Passing the flag as well overrides this.
	If (($options_v.customCharacters#Null) && ($options_v.useCustom=Null))
		$settings_o.useCustom:=($settings_o.customCharacters#"")
	End if

	If (($options_v.excludedCharacters#Null) && ($options_v.useExcluded=Null))
		$settings_o.useExcluded:=($settings_o.excludedCharacters#"")
	End if

End if

// A single length is the common case, so it is worth saying in one word.
If ($settings_o.length#Null)
	$settings_o.minLength:=Num($settings_o.length)
	$settings_o.maxLength:=Num($settings_o.length)
End if

If ($settings_o.type=Null)
	$settings_o.type:=Fnd_Pswd_TypeRandom
End if

// The generator draws a length from the span between the two, so an inverted
//   pair has to be settled before it gets there rather than after.
If (Num($settings_o.minLength)>Num($settings_o.maxLength))
	$settings_o.maxLength:=$settings_o.minLength
End if
