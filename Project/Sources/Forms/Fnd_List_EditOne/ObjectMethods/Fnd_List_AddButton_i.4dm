// ----------------------------------------------------
// Object Method: [Fnd_List].Fnd_List_EditOne.Fnd_List_AddButton_i

// Created by Dave Batton on Mar 25, 2004
// Modified by Ed Heckman, October 27, 2015
// ----------------------------------------------------


var $item_t : Text
var $winLeft_i; $winTop_i; $listLeft_i; $listTop_i; $ignore_i : Integer

Case of 
	: (Form event code=On Clicked)
		$item_t:=Fnd_Gen_GetString("Fnd_List"; "NewItemDefault")
		
		// Add the item to the top of the list.
		
		If (Count list items(Form.editOneListItems)>0)
			SELECT LIST ITEMS BY POSITION(Form.editOneListItems; 1)
			INSERT IN LIST(Form.editOneListItems; *; $item_t; 0)
		Else 
			APPEND TO LIST(Form.editOneListItems; $item_t; 0)
		End if 
		//REDRAW LIST(Form.editOneListItems)
		
		// These lines will select the item so the user can type the list title.
		
		GET WINDOW RECT($winLeft_i; $winTop_i; $ignore_i; $ignore_i)
		OBJECT GET COORDINATES(*; "Fnd_List_EditOneListItems_i"; $listLeft_i; $listTop_i; $ignore_i; $ignore_i)
		POST EVENT(Mouse down event; 0; Tickcount; ($winLeft_i+$listLeft_i+2); ($winTop_i+$listTop_i+2); Command key mask; Current process)
		POST KEY(Character code("A"); Command key mask; Current process)
End case 
