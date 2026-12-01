// ----------------------------------------------------
// Form Method: [Fnd_SqNo].Fnd_SqNo_Editor

// Created by Dave Batton on Nov 27, 2003
// Modified by Dave Batton on May 30, 2004
//   Changed the Fnd_Gen_GetString calls to Fnd_Gen_GetString and wrapped
//      the Fnd_Loc_FixButtonWidths call in an EXECUTE so the Localization
//      component isn't required.
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $biggestMove_i; $move_i; $left_i; $top_i; $right_i; $bottom_i : Integer
var $showAllButtons_b : Boolean

Case of 
	: (Form event code=On Load)
		Form.Label1_t:=Fnd_Gen_GetString("Fnd_SqNo"; "ListTitle")
		
		$showAllButtons_b:=Fnd_SqNo_IsInDesignGroup
		
		// Localize the buttons.  Keep track of how much bigger the largest one gets.
		$move_i:=Fnd_Gen_ButtonText("Fnd_SqNo_AddGroupButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "AddButton"); Align right)
		$biggestMove_i:=Fnd_Gen_ButtonText("Fnd_SqNo_EditGroupButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "EditButton"); Align right)
		If (($showAllButtons_b) & ($move_i<$biggestMove_i))  // Move will be negative.
			$biggestMove_i:=$move_i
		End if 
		$move_i:=Fnd_Gen_ButtonText("Fnd_SqNo_DeleteGroupButton_i"; Fnd_Gen_GetString("Fnd_SqNo"; "DeleteButton"); Align right)
		If (($showAllButtons_b) & ($move_i<$biggestMove_i))
			$biggestMove_i:=$move_i
		End if 
		
		// Make all of the buttons the same size again. 
		If (Fnd_Gen_ComponentAvailable("Fnd_Loc"))  // DB060228
			EXECUTE METHOD("Fnd_Loc_FixButtonWidths"; *; OBJECT Get pointer(Object named; "Fnd_SqNo_AddGroupButton_i"); OBJECT Get pointer(Object named; "Fnd_SqNo_EditGroupButton_i"); OBJECT Get pointer(Object named; "Fnd_SqNo_DeleteGroupButton_i"))
		End if 
		
		// Now move the list to make room for the buttons.
		If ($biggestMove_i<0)
			OBJECT GET COORDINATES(*; "Fnd_SqNo_NamesList_i"; $left_i; $top_i; $right_i; $bottom_i)
			$right_i:=$right_i+$biggestMove_i  // The move is negative.
			OBJECT MOVE(*; "Fnd_SqNo_NamesList_i"; $left_i; $top_i; $right_i; $bottom_i; *)
		End if 
		
		// Hide the Add and Delete buttons if the user isn't the Designer.
		If ($showAllButtons_b)
			OBJECT SET ENTERABLE(*; "Fnd_SqNo_NamesList_i"; True)
		Else 
			OBJECT SET ENTERABLE(*; "Fnd_SqNo_NamesList_i"; False)
			OBJECT GET COORDINATES(*; "Fnd_SqNo_AddGroupButton_i"; $left_i; $top_i; $right_i; $bottom_i)
			OBJECT SET VISIBLE(*; "Fnd_SqNo_AddGroupButton_i"; False)
			OBJECT SET VISIBLE(*; "Fnd_SqNo_DeleteGroupButton_i"; False)
			OBJECT MOVE(*; "Fnd_SqNo_EditGroupButton_i"; $left_i; $top_i; $right_i; $bottom_i; *)
		End if 
		
		// Start with no items selected.
		SELECT LIST ITEMS BY POSITION(Form.NamesList_i; 0)
		//REDRAW LIST(Form.NamesList_i)
End case 

If (Selected list items(Form.NamesList_i)>0)  // A group is selected.
	OBJECT SET ENABLED(*; "Fnd_SqNo_EditGroupButton_i"; True)
	OBJECT SET ENABLED(*; "Fnd_SqNo_DeleteGroupButton_i"; True)
Else 
	OBJECT SET ENABLED(*; "Fnd_SqNo_EditGroupButton_i"; False)
	OBJECT SET ENABLED(*; "Fnd_SqNo_DeleteGroupButton_i"; False)
End if 

Fnd_Gen_FormMethod