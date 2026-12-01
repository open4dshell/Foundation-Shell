// ----------------------------------------------------
// Object Method: [Fnd_List].Fnd_List_EditOne.Fnd_List_DeleteButton_i

// Created by Dave Batton on Mar 25, 2004
// Modified by: Walt Nelson (2/11/10) to fix delete button
// Modified by Ed Heckman, October 27, 2015
// ----------------------------------------------------

var $itemRef_t : Integer
var $enterable_b : Boolean
var $item_t : Text

Case of 
	: (Form event code=On Clicked)
		GET LIST ITEM(Form.editOneListItems; Selected list items(Form.editOneListItems); $itemRef_t; $item_t)
		//GET LIST ITEM PROPERTIES(◊Fnd_List_EditOneListItems_i;$itemRef_t;$enterable_b)  ` original
		GET LIST ITEM PROPERTIES(Form.editOneListItems; *; $enterable_b)  // fix???? wwn (2/11/10)
		
		If ($enterable_b)
			DELETE FROM LIST(Form.editOneListItems; *; *)
			If (Selected list items(Form.editOneListItems)>Count list items(Form.editOneListItems))
				SELECT LIST ITEMS BY POSITION(Form.editOneListItems; 0)
			End if 
			//REDRAW LIST(Form.editOneListItems)
		End if 
End case 
