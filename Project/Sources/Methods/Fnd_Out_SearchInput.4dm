//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchInput

// Object method body of the search box's input, in either platform set. Typing
//   restarts a 1/3 second timer that the form method acts on; Enter or leaving
//   the field searches at once. Shows the focus ring while the field has the focus.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-04
// ----------------------------------------------------

Case of 
	: (Form event code=On After Keystroke)
		Fnd.out.searchText:=Get edited text
		Fnd_Out_SearchShowClear
		SET TIMER(20)
		
	: (Form event code=On Data Change)
		SET TIMER(0)
		Fnd_Out_SearchShowClear
		CALL FORM(Current form window; "Fnd_Out_SearchRun"; Fnd.out.searchText)
		
	: (Form event code=On Getting Focus)
		OBJECT SET VISIBLE(*; "ring_"+Choose(Is macOS; "mac"; "win"); True)  // The focus ring round the whole box
		
	: (Form event code=On Losing Focus)
		OBJECT SET VISIBLE(*; "ring_"+Choose(Is macOS; "mac"; "win"); False)
End case 
