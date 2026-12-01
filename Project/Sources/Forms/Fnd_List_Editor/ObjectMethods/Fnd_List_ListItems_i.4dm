// ----------------------------------------------------
// Object Method: Fnd_List_Editor.Fnd_List_ListItems_i

// Created by Dave Batton on Nov 27, 2003
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $itemRef_i; $subList_i; $mouseX_i; $mouseY_i; $mouseButton_i; $dropPosition_i; $dragPosition_i : Integer
var $itemText_t : Text
var $expanded_b; $enterable_b : Boolean


Case of 
	: (Form event code=On Double Clicked)
		EDIT ITEM(*; "Fnd_List_ListItems_i")  // EDIT ITEM wants a variable or an object name, not the list reference
		
		
	: (Form event code=On Drop)
		$dropPosition_i:=Drop position
		If ($dropPosition_i=-1)  // It was dropped below the last item.
			$dropPosition_i:=Count list items(Form.listItems)+1
		End if 
		GET LIST ITEM(Form.listItems; Selected list items(Form.listItems); $itemRef_i; $itemText_t; $subList_i; $expanded_b)
		If ($itemRef_i#0)
			GET LIST ITEM PROPERTIES(Form.listItems; $itemRef_i; $enterable_b)  // Only Design environment created items will have ref nos.
		Else 
			$enterable_b:=True
		End if 
		$dragPosition_i:=Selected list items(Form.listItems)
		DELETE FROM LIST(Form.listItems; *)
		If ($dropPosition_i>$dragPosition_i)
			$dropPosition_i:=$dropPosition_i-1  // We need to account for the deleted item.
		End if 
		SELECT LIST ITEMS BY POSITION(Form.listItems; $dropPosition_i)
		If ($dropPosition_i<=Count list items(Form.listItems))
			INSERT IN LIST(Form.listItems; *; $itemText_t; $itemRef_i; $subList_i; $expanded_b)
		Else 
			APPEND TO LIST(Form.listItems; $itemText_t; $itemRef_i; $subList_i; $expanded_b)
		End if 
		If (($itemRef_i#0) & (Not($enterable_b)))  // Restore this property.
			SET LIST ITEM PROPERTIES(Form.listItems; 0; $enterable_b; Plain; 0)
		End if 
		//REDRAW LIST(Form.listItems)
		Form.listItemsModified:=True
		
		
	: (Form event code=On Data Change)
		Form.listItemsModified:=True
End case 