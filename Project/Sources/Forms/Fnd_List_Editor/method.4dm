// ----------------------------------------------------
// Form Method: [Fnd_List].Fnd_List_Editor

// Created by Dave Batton on Nov 27, 2003
// Modified by Dave Batton on Jun 2, 2004
//   Localized the dialog.
// Modified by Dave Batton on Aug 2, 2004
//   The Fnd_Gen_ButtonText calls now moves the Delete and Sort buttons directly.
// Modified by Ed Heckman, October 27, 2015
// ----------------------------------------------------


var $itemRef_i : Integer
var $itemText_t : Text

Case of 
	: (Form event code=On Load)
		Form.label1:=Fnd_Gen_GetString("Fnd_List"; "ListsLabel")
		Form.label2:=Fnd_Gen_GetString("Fnd_List"; "ListItemsLabel")
		Fnd_Gen_ButtonText("Fnd_List_AddButton_i"; Fnd_Gen_GetString("Fnd_List"; "AddButton"); Align left; "Fnd_List_DeleteButton_i"; "Fnd_List_SortButton_i")
		Fnd_Gen_ButtonText("Fnd_List_DeleteButton_i"; Fnd_Gen_GetString("Fnd_List"; "DeleteButton"); Align left; "Fnd_List_SortButton_i")
		Fnd_Gen_ButtonText("Fnd_List_SortButton_i"; Fnd_Gen_GetString("Fnd_List"; "SortButton"); Align left)
		
		Form.listItems:=New list
		Form.listItemsModified:=False
		
		If (Count list items(Form.listOfLists)=0)
			Form.selectedListName:=""
		Else 
			SELECT LIST ITEMS BY POSITION(Form.listOfLists; 1)
			GET LIST ITEM(Form.listOfLists; 1; $itemRef_i; $itemText_t)
			Form.selectedListName:=$itemText_t
			Fnd_List_UpdateItemsList
		End if 
		
End case 

If ((Form event code=On Load) | (Form event code=On Clicked))
	If (Selected list items(Form.listOfLists)>0)
		OBJECT SET ENABLED(*; "Fnd_List_AddButton_i"; True)
		If (Count list items(Form.listItems)>1)
			OBJECT SET ENABLED(*; "Fnd_List_SortButton_i"; True)
		Else 
			OBJECT SET ENABLED(*; "Fnd_List_SortButton_i"; False)
		End if 
		If (Selected list items(Form.listItems)>0)
			OBJECT SET ENABLED(*; "Fnd_List_DeleteButton_i"; True)
		Else 
			OBJECT SET ENABLED(*; "Fnd_List_DeleteButton_i"; False)
		End if 
		
	Else 
		OBJECT SET ENABLED(*; "Fnd_List_AddButton_i"; False)
		OBJECT SET ENABLED(*; "Fnd_List_DeleteButton_i"; False)
		OBJECT SET ENABLED(*; "Fnd_List_SortButton_i"; False)
	End if 
End if 

Fnd_Gen_FormMethod
