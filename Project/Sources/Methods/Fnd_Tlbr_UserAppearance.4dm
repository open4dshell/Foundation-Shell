//%attributes = {"invisible":true,"folder":"Fnd_Tlbr","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tlbr_UserAppearance (setting{; value}) --> Text

// Sets and gets the toolbar appearance the user chose in View Options, saved in the
//   user's preferences. A user value overrides the one set by Fnd_Tlbr_Appearance.
// The settings are those of Fnd_Tlbr_Appearance, and "scheme": the application's colour
//   scheme, "Light", "Dark" or empty for the system's.
// An empty value removes the user's choice; an empty setting with a value of "" removes
//   them all. The choices are read once per session, and the scheme applied then.

// Access: Private

// Parameters:
//   $setting_t : Text : The setting
//   $value_t : Text : The user's value (optional)

// Returns:
//   $0 : Text : The user's value, or empty

// Created by Wayne Stewart (Claude) on 2026-12-12
// ----------------------------------------------------

#DECLARE($setting_t : Text; $value_t : Text) : Text

var $key_t; $current_t; $scheme_t : Text
var $saved_o : Object

Fnd_Tlbr_Init

$setting_t:=Lowercase($setting_t)  // Object keys are case-sensitive

If (Storage.Fnd.Tlbr.user=Null)
	$saved_o:=Fnd_Pref_GetObject("Fnd_Tlbr: Appearance")
	Use (Storage.Fnd.Tlbr)
		Storage.Fnd.Tlbr.user:=New shared object
		For each ($key_t; $saved_o)
			Storage.Fnd.Tlbr.user[$key_t]:=String($saved_o[$key_t])
		End for each 
	End use 
	If (String($saved_o.scheme)#"")
		$scheme_t:=Lowercase($saved_o.scheme)
	End if 
End if 

If (Count parameters>=2)
	Use (Storage.Fnd.Tlbr)
		Case of 
			: ($setting_t="")
				For each ($key_t; OB Keys(Storage.Fnd.Tlbr.user))
					OB REMOVE(Storage.Fnd.Tlbr.user; $key_t)
				End for each 
				
			: ($value_t="")
				OB REMOVE(Storage.Fnd.Tlbr.user; $setting_t)
				
			Else 
				Storage.Fnd.Tlbr.user[$setting_t]:=$value_t
		End case 
	End use 
	
	Fnd_Pref_SetObject("Fnd_Tlbr: Appearance"; OB Copy(Storage.Fnd.Tlbr.user))
	
	If (($setting_t="scheme") | ($setting_t=""))
		$scheme_t:=Lowercase(String(Storage.Fnd.Tlbr.user.scheme))
		If ($scheme_t="")
			$scheme_t:="inherited"
		End if 
	End if 
	
	Fnd.Tlbr.ButtonsAreValid_b:=False
	Fnd.Tlbr.BackgroundIsValid_b:=False
End if 

// The scheme is set in the host as well, since a component's own setting reaches only
//   the component's forms
If ($scheme_t#"")
	SET APPLICATION COLOR SCHEME($scheme_t)
	If (Fnd_Shell_DoesMethodExist("Fnd_Host_ExecuteFormula")=1)
		EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; "SET APPLICATION COLOR SCHEME(\""+$scheme_t+"\")")
	End if 
End if 

If ($setting_t#"")
	$current_t:=String(Storage.Fnd.Tlbr.user[$setting_t])
End if 

return $current_t
