// ----------------------------------------------------
// Form Method: [Fnd_List].Fnd_List_EditOne

// Created by Dave Batton on Oct 4, 2003
// Modified by Dave Batton on Aug 2, 2004
//   The Fnd_Gen_ButtonText calls now moves the Cancel button directly.
// Modified by Ed Heckman, October 27, 2015
// ----------------------------------------------------

var $move_i; $biggestMove_i; $left_i; $top_i; $right_i; $bottom_i : Integer

Case of 
	: (Form event code=On Load)
		If (Fnd_Gen_ComponentAvailable("Fnd_Loc"))  // We need this for Fnd_Loc_FixButtonWidths, but might as well bracket all of this.
			// Localize the buttons.  Keep track of how much bigger the largest one gets.
			$move_i:=Fnd_Gen_ButtonText("Fnd_List_AddButton_i"; Fnd_Gen_GetString("Fnd_List"; "AddButton"); Align right)
			$biggestMove_i:=Fnd_Gen_ButtonText("Fnd_List_DeleteButton_i"; Fnd_Gen_GetString("Fnd_List"; "DeleteButton"); Align right)
			If ($move_i<$biggestMove_i)  // Move will be negative.
				$biggestMove_i:=$move_i
			End if 
			$move_i:=Fnd_Gen_ButtonText("Fnd_List_SortButton_i"; Fnd_Gen_GetString("Fnd_List"; "SortButton"); Align right)
			If ($move_i<$biggestMove_i)
				$biggestMove_i:=$move_i
			End if 
			
			// Make all of the buttons the same size again. 
			Fnd_Loc_FixButtonWidths(OBJECT Get pointer(Object named; "Fnd_List_AddButton_i"); \
				OBJECT Get pointer(Object named; "Fnd_List_DeleteButton_i"); \
				OBJECT Get pointer(Object named; "Fnd_List_SortButton_i"))
			
			// Now move the list to make room for the buttons.
			If ($biggestMove_i<0)
				OBJECT GET COORDINATES(*; "Fnd_List_EditOneListItems_i"; $left_i; $top_i; $right_i; $bottom_i)
				$right_i:=$right_i+$biggestMove_i  // The move is negative.
				OBJECT MOVE(*; "Fnd_List_EditOneListItems_i"; $left_i; $top_i; $right_i; $bottom_i; *)
			End if 
			
			// Localize the OK and Cancel buttons.
			Fnd_Gen_ButtonText("Fnd_List_OKButton_i"; Fnd_Gen_GetString("Fnd_List"; "OKButton"); Align right; "Fnd_List_CancelButton_i")
			Fnd_Gen_ButtonText("Fnd_List_CancelButton_i"; Fnd_Gen_GetString("Fnd_List"; "CancelButton"); Align right)
		End if 
End case 


If ((Form event code=On Load) | (Form event code=On Clicked))
	If (Count list items(Form.editOneListItems)>1)
		OBJECT SET ENABLED(*; "Fnd_List_SortButton_i"; True)
	Else 
		OBJECT SET ENABLED(*; "Fnd_List_SortButton_i"; False)
	End if 
	If (Selected list items(Form.editOneListItems)>0)
		OBJECT SET ENABLED(*; "Fnd_List_DeleteButton_i"; True)
	Else 
		OBJECT SET ENABLED(*; "Fnd_List_DeleteButton_i"; False)
	End if 
End if 