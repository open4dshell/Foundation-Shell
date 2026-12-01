// ----------------------------------------------------
// Form Method: Fnd_Pswd_Generator

// Created by Dave Batton on Mar 14, 2004
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $settings_o : Object

Case of 
		
	: (Form event code=On Load)
		
		Fnd_Pswd_Init
		
		Form.typeLabel:=Fnd_Gen_GetString("Fnd_Pswd"; "Type")
		Form.lengthLabel:=Fnd_Gen_GetString("Fnd_Pswd"; "Length")
		
		// Objects are addressed by name rather than by their variable, because
		//   with the Form object there is no variable to pass.
		OBJECT SET TITLE(*; "group_characters"; Fnd_Gen_GetString("Fnd_Pswd"; "CharsAllowedGroupLabel"))
		OBJECT SET TITLE(*; "check_uppercase"; Fnd_Gen_GetString("Fnd_Pswd"; "UppercaseLetters"))
		OBJECT SET TITLE(*; "check_lowercase"; Fnd_Gen_GetString("Fnd_Pswd"; "LowercaseLetters"))
		OBJECT SET TITLE(*; "check_numbers"; Fnd_Gen_GetString("Fnd_Pswd"; "Numbers"))
		OBJECT SET TITLE(*; "check_symbols"; Fnd_Gen_GetString("Fnd_Pswd"; "Symbols"))
		OBJECT SET TITLE(*; "check_custom"; Fnd_Gen_GetString("Fnd_Pswd"; "Custom"))
		OBJECT SET TITLE(*; "check_exclude"; Fnd_Gen_GetString("Fnd_Pswd"; "Exclude"))
		OBJECT SET TITLE(*; "btn_generate"; Fnd_Gen_GetString("Fnd_Pswd"; "GenerateButton"))
		OBJECT SET TITLE(*; "btn_copy"; Fnd_Gen_GetString("Fnd_Pswd"; "CopyButton"))
		OBJECT SET TITLE(*; "btn_ok"; Fnd_Gen_GetString("Fnd_Pswd"; "OKButton"))
		OBJECT SET TITLE(*; "btn_cancel"; Fnd_Gen_GetString("Fnd_Pswd"; "CancelButton"))
		
		// An object driven drop-down list: values is what it shows, index is
		//   the zero based selection. Any other property it holds is ignored.
		Form.type:=New object(\
			"values"; New collection(\
			Fnd_Gen_GetString("Fnd_Pswd"; "TypeRandom"); \
			Fnd_Gen_GetString("Fnd_Pswd"; "TypePronounceable"); \
			Fnd_Gen_GetString("Fnd_Pswd"; "TypePIN")); \
			"index"; 0)
		
		// Seeded from the stored settings, then left alone until OK.
		$settings_o:=Fnd_Pswd_Settings
		
		Form.useUppercase:=Bool($settings_o.useUppercase)
		Form.useLowercase:=Bool($settings_o.useLowercase)
		Form.useNumbers:=Bool($settings_o.useNumbers)
		Form.useSymbols:=Bool($settings_o.useSymbols)
		
		Form.useCustom:=Bool($settings_o.useCustom)
		Form.customCharacters:=String($settings_o.customCharacters)
		Form.useExcluded:=Bool($settings_o.useExcluded)
		Form.excludedCharacters:=String($settings_o.excludedCharacters)
		
		Form.length:=Num($settings_o.maxLength)
		
		Fnd_Pswd_GeneratorRefresh
		
	: (Form event code=On Validate)
		
		// OK only, so cancelling leaves the module as it was found.
		Fnd_Pswd_GeneratorApply
		
End case 
