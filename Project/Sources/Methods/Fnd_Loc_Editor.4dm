//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Loc","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Loc_Editor ({number})

// Displays the Localization List Editor window in a new process.

// Access: Shared

// Parameters: 
//   $inNumber_i : Longint : Used internally by this method

// Returns: Nothing

// Created by Dave Batton on Jun 11, 2004
// Modified by Dave Batton on Nov 23, 2004
//   Now compiles without the Fnd_Shell component.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inNumber_i : Integer)

var $processNumber_i; $width_i; $height_i : Integer
var $processName_t : Text
var $form_o : Object

Fnd_Loc_Init

If (Count parameters>=1)
	//SET MENU BAR(1)
	FORM GET PROPERTIES("Fnd_Loc_Editor"; $width_i; $height_i)
	Fnd_Gen_CenterWindow($width_i; $height_i; Plain form window; Fnd_Wnd_CenterOnScreen; "Foundation Localization Editor"; True)
	// The editor's state lives on the dialog's Form object; *_c are the list boxes' collections,
	//   *Pos_i the chosen rows (1-based, 0 = none).
	$form_o:=New object("LanguageCodes_c"; New collection; "Language2Code_t"; ""; \
		"Modules_c"; New collection; "Groups_c"; New collection; "Codes_c"; New collection; \
		"GroupCodes_c"; New collection; "StringsEN_c"; New collection; "StringsXX_c"; New collection; \
		"ModulePos_i"; 0; "GroupPos_i"; 0; "CodePos_i"; 0; \
		"ModuleName_t"; ""; "OriginalModName_t"; ""; "GroupName_t"; ""; \
		"LookupCode_t"; ""; "StringEN_t"; ""; "StringXX_t"; ""; "ModuleModified_b"; False)
	DIALOG("Fnd_Loc_Editor"; $form_o)
	CLOSE WINDOW
	
Else 
	If (Count users=1)
		If (Fnd_Loc_Editor_EditorClosed)  // Make sure the List Editor window isn't open.
			$processName_t:="$Localization Editor"
			$processNumber_i:=New process(Current method name; Fnd_Gen_DefaultStackSize; $processName_t; 1; *)
			BRING TO FRONT($processNumber_i)
			Fnd_Shell_ExcludeFromQuit($processName_t)
			//If (Fnd_Gen_ComponentAvailable("Fnd_Shell"))
			//EXECUTE METHOD("Fnd_Shell_ExcludeFromQuit"; *; $processName_t)
			//End if 
		End if 
		
	Else 
		ALERT("The Localization Editor cannot be used while other users are online.")
	End if 
End if 
