// ----------------------------------------------------

// Form Method: Fnd_Loc_Editor


// Created by Dave Batton on Jun 11, 2004

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


Case of
	: (Form event code=On Load)
		// Someday the plan is to support more than two languages.
		
		Form.LanguageCodes_c:=New collection("EN"; "FR")  // Currently these routines support only English and French.

		// Right now, it's just English and French.

		Form.Language2Code_t:=Form.LanguageCodes_c[1]  //  The second language to display.
		
		
		Fnd_Loc_Editor_LoadModules
		
		
	: (Form event code=On Close Box)
		Fnd_Loc_Editor_ClickOnModsList
		CANCEL
		
		
	: (Form event code=On Activate)
		Fnd_Loc_Editor_EditorClosed
End case 
