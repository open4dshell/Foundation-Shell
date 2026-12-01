// ----------------------------------------------------
// Form Method: Fnd_List_ChoiceList

// Created by Dave Batton on Sep 2, 2003
// Modified by Dave Batton on Jun 2, 2004
//   Fixed a bug that caused the Cancel button to move the wrong way
//   if the OK button was resized due to localization.
// Modified by Dave Batton on Aug 2, 2004
//   The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
// Modified by Dave Batton on Apr 5, 2005
//   Added support for the optional New button.
// Modified by Ed Heckman, October 27, 2015
// Modified by wwn November 9, 2015:  per Dave Nasralla's note RE: 
// v15 changed the way OBJECT GET COORDINATES works with ListBoxes
// Mod by Wayne Stewart, (2019-11-13) - Use Fnd.list object
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $OKButton_ptr; $CancelButton_ptr; $NewButton_ptr : Pointer

Case of 
	: (Form event code=On Load)
		$OKButton_ptr:=OBJECT Get pointer(Object named; "Fnd_List_OKButton_i")
		$CancelButton_ptr:=OBJECT Get pointer(Object named; "Fnd_List_CancelButton_i")
		$NewButton_ptr:=OBJECT Get pointer(Object named; "Fnd_List_NewButton_i")
		
		Fnd.List.SelectedElement:=0
		Form.TypeAheadString:=""  // Initialise the type ahead string
		
		Fnd_Gen_ButtonText("Fnd_List_OKButton_i"; Fnd_Gen_GetString("Fnd_Gen"; "OK"); Align right; $CancelButton_ptr)
		//Fnd_Gen_ButtonText("Fnd_List_CancelButton_i"; Fnd_Gen_GetString("Fnd_Gen"; "Cancel"); Align right)
		Fnd_Gen_ButtonText($CancelButton_ptr; Fnd_Gen_GetString("Fnd_Gen"; "Cancel"); Align right)
		
		If (Length(Fnd.List.NewButtonLabel)>0)
			Fnd_Gen_ButtonText("Fnd_List_NewButton_i"; Fnd.List.NewButtonLabel; Align left)
		Else 
			OBJECT SET VISIBLE(*; "Fnd_List_NewButton_i"; False)
		End if 
		
		// If there's no prompt, resize the list box to use that space.
		If (Length(Fnd.List.Prompt)=0)
			OBJECT GET COORDINATES(*; "Fnd_List_ListBox"; $left_i; $top_i; $right_i; $bottom_i)  // November 9, 2015: wwn
			$top_i:=20
			OBJECT MOVE(*; "Fnd_List_ListBox"; $left_i; $top_i; $right_i; $bottom_i; *)  // November 9, 2015: wwn
		End if 
		
	: (Form event code=On Timer)
		// See Fnd_List_TypeAhead ()
		Form.TypeAheadString:=""
		SET TIMER(0)
		
		
End case 


// Do this stuff for any event.
OBJECT SET ENABLED(*; "Fnd_List_OKButton_i"; (Form.Position>0))
Fnd.List.SelectedElement:=Form.Position
