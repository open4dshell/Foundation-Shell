// ----------------------------------------------------

// Object Method: [Fnd_List].Fnd_List_Editor.<>Fnd_List_ListOfLists_i


// Created by Dave Batton on Nov 27, 2003

// ----------------------------------------------------


var $itemRef_i : Integer
var $listName_t : Text
var $enterable_b : Boolean

Case of 
	: (Form event code=On Clicked)  // A different list item was selected.
		
		GET LIST ITEM(Form.listOfLists; Selected list items(Form.listOfLists); $itemRef_i; $listName_t)
		GET LIST ITEM PROPERTIES(Form.listOfLists; $itemRef_i; $enterable_b)
		
		If ($listName_t#Form.selectedListName)  // A different list name was selected.
			
			Fnd_List_SaveListItems
			
			// Repopulate the Items list.
			
			Form.selectedListName:=$listName_t
			Fnd_List_UpdateItemsList
		End if 
End case 

