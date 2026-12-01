// ----------------------------------------------------
// Object Method: [Fnd_List].Fnd_List_Editor.Fnd_List_SortButton_i

// Created by Dave Batton on Mar 25, 2004
// Modified by Ed Heckman, October 27, 2015
// ----------------------------------------------------


Case of 
	: (Form event code=On Clicked)
		If (Macintosh option down)
			SORT LIST(Form.listItems; <)
		Else 
			SORT LIST(Form.listItems; >)
		End if 
		
		//REDRAW LIST(Form.listItems)
		
		Form.listItemsModified:=True
End case 
