//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_UpdateItemsList

// Assumes the proper [Lists] record is loaded.
// Assumes any previous changes to the list have been saved.
// Called from the [Constants].ListEditor form.

// Access: Private

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Dec 21, 2003
// Modified by Ed Heckman, October 27, 2015
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-02 - Host hands the list reference back through Fnd_List_SetLoadedList
// ----------------------------------------------------

var $formula_t : Text

If (Fnd.List.listItemsModified)
	Fnd_Gen_BugAlert(Current method name; "Attempted to update the items list before saving "+"changes to the currently displayed list.")
End if 

// Get rid of anything currently in the Items list.
CLEAR LIST(Fnd.List.listItems; *)

Fnd.List.loadedListRef:=0
$formula_t:="Fnd_List_SetLoadedList("+Command name(383)+"(\""+Fnd.List.selectedListName+"\"))"  // 383 = Load list
EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
Fnd.List.listItems:=Fnd.List.loadedListRef

// If this list didn't exist, create a new one.
If (Not(Is a list(Fnd.List.listItems)))
	Fnd.List.listItems:=New list
End if 

OBJECT SET ENTERABLE(*; "Fnd_List_ListItems_i"; True)
SELECT LIST ITEMS BY POSITION(Fnd.List.listItems; Num(Count list items(Fnd.List.listItems)>0))  // 4D will highlight it anyway. This just causes our buttons to enable.
//REDRAW LIST(Fnd.List.listItems)