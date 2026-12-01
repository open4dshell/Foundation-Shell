// ----------------------------------------------------
// Object Method: [Fnd_List].Fnd_List_Editor.Fnd_List_DeleteButton_i

// Created by Dave Batton on Mar 25, 2004
// Modified by: Walt Nelson (3/10/10) to fix delete button
// Modified by Ed Heckman, October 27, 2015
// ----------------------------------------------------

var $itemRef_i : Integer
var $item_t : Text
var $enterable_b : Boolean

Case of 
	: (Form event code=On Clicked)
		GET LIST ITEM(Form.listItems; Selected list items(Form.listItems); $itemRef_i; $item_t)
		GET LIST ITEM PROPERTIES(Form.listItems; $itemRef_i; $enterable_b)
		
		//If ($enterable_b)
		// Modified by: Walt Nelson (3/10/10) $enterable_b always returns false and $itemRef_i returns 0 - why?
		DELETE FROM LIST(Form.listItems; *; *)
		If (Selected list items(Form.listItems)>Count list items(Form.listItems))
			SELECT LIST ITEMS BY POSITION(Form.listItems; 0)
		End if 
		//REDRAW LIST(Form.listItems)
		Form.listItemsModified:=True
		//End if 
End case 
