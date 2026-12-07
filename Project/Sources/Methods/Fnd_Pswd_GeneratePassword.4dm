//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Pswd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Pswd_GeneratePassword ({options}) --> Text

// Generates a password.

// With no parameter it uses the module's stored settings, as it always has.
// Pass an object to generate under different settings without changing the
// stored ones, which is also what makes it safe to call from a worker:
// ```
//   Fnd_Pswd_GeneratePassword({length: 16; useSymbols: False})
//   Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePronounceable})
//   Fnd_Pswd_GeneratePassword({type: Fnd_Pswd_TypePIN; length: 6})
// ```

// The three types:
//   Fnd_Pswd_TypeRandom        - characters drawn from the classes in use
//   Fnd_Pswd_TypePronounceable - syllables, in the shape macOS offers; see
//                                Fnd_Pswd_Pronounceable for the exact form
//   Fnd_Pswd_TypePIN           - digits only, and the exclusion list does not
//                                apply, so all ten are available

// A random password holds at least one character from every class in use, so
// asking for numbers means getting one. Set requireEachClass to False for the
// older behaviour of drawing every character from the pooled set.

// Access: Shared

// Parameters:
//   $options_v : Variant : Settings to override for this call (optional)

// Returns:
//   $password_t : Text : The generated password

// Created by Dave Batton on Mar 16, 2004
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($options_v : Variant)->$password_t : Text

var $settings_o : Object
var $classes_c; $characters_c : Collection
var $validChars_t; $class_t; $held_t : Text
var $length_i; $position_i; $swap_i : Integer

If (Count parameters>=1)
	$settings_o:=Fnd_Pswd_Settings($options_v)
	
Else 
	$settings_o:=Fnd_Pswd_Settings
	
End if 

If ($settings_o.type=Fnd_Pswd_TypePronounceable)
	$password_t:=Fnd_Pswd_Pronounceable($settings_o)
	return 
	
End if 

If ($settings_o.type=Fnd_Pswd_TypePIN)
	// Deliberately not filtered. A PIN with 0 and 1 struck out because they
	//   look like O and l is a PIN nobody asked for.
	$classes_c:=New collection("0123456789")
	
Else 
	$classes_c:=Fnd_Pswd_ClassCharacters($settings_o)
	
End if 

$validChars_t:=$classes_c.join("")

If ($validChars_t="")
	$password_t:=""
	return 
	
End if 

$length_i:=Num($settings_o.minLength)+Fnd_Pswd_RandomBelow(Num($settings_o.maxLength)-Num($settings_o.minLength)+1)

$characters_c:=New collection

// One from each class before anything else, so that a class being switched on
//   means it actually appears. Drawing every character from the pooled set left
//   an eight character password from the default classes with no digit in it
//   about one time in six.
If ((Bool($settings_o.requireEachClass)) && ($length_i>=$classes_c.length))
	
	For each ($class_t; $classes_c)
		$characters_c.push($class_t[[Fnd_Pswd_RandomBelow(Length($class_t))+1]])
	End for each 
	
End if 

While ($characters_c.length<$length_i)
	$characters_c.push($validChars_t[[Fnd_Pswd_RandomBelow(Length($validChars_t))+1]])
End while 

// Shuffled, or the guaranteed characters would sit in class order at the front
//   and the first few positions would give the alphabet away.
For ($position_i; $characters_c.length-1; 1; -1)
	$swap_i:=Fnd_Pswd_RandomBelow($position_i+1)
	$held_t:=$characters_c[$position_i]
	$characters_c[$position_i]:=$characters_c[$swap_i]
	$characters_c[$swap_i]:=$held_t
End for 

$password_t:=$characters_c.join("")
