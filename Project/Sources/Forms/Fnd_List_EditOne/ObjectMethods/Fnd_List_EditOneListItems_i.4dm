// ----------------------------------------------------
// Object Method: Fnd_List_EditOne.Fnd_List_EditOneListItems_i

// Created by Dave Batton on Oct 10, 2003
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

var $mouseX; $mouseY; $mouseButton; $itemRef; $dropPosition; $subList; $dragPosition : Integer
var $itemText : Text
var $expanded; $enterable : Boolean

Case of 
	: (Form event code=On Double Clicked)
		EDIT ITEM(*; "Fnd_List_EditOneListItems_i")  // EDIT ITEM wants a variable or an object name, not the list reference
		
		
	: (Form event code=On Drop)
		$dropPosition:=Drop position
		If ($dropPosition=-1)  // It was dropped below the last item.
			$dropPosition:=Count list items(Form.editOneListItems)+1
		End if 
		GET LIST ITEM(Form.editOneListItems; Selected list items(Form.editOneListItems); $itemRef; $itemText; $subList; $expanded)
		If ($itemRef#0)
			GET LIST ITEM PROPERTIES(Form.editOneListItems; $itemRef; $enterable)
		End if 
		$dragPosition:=Selected list items(Form.editOneListItems)
		DELETE FROM LIST(Form.editOneListItems; *)
		If ($dropPosition>$dragPosition)
			$dropPosition:=$dropPosition-1  // We need to account for the deleted item.
		End if 
		SELECT LIST ITEMS BY POSITION(Form.editOneListItems; $dropPosition)
		If ($dropPosition<=Count list items(Form.editOneListItems))
			INSERT IN LIST(Form.editOneListItems; *; $itemText; $itemRef; $subList; $expanded)
		Else 
			APPEND TO LIST(Form.editOneListItems; $itemText; $itemRef; $subList; $expanded)
		End if 
		If (($itemRef#0) & (Not($enterable)))  // Restore this property.
			SET LIST ITEM PROPERTIES(Form.editOneListItems; 0; $enterable; Plain; 0)
		End if 
		//REDRAW LIST(Form.editOneListItems)
End case 