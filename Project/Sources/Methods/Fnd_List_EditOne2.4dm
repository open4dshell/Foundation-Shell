//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_EditOne2 (list name)

// Called as a new process by Fnd_List_EditOne to edit a list.

// Access: Private

// Parameters: 
//   $listName_t : Text : The list name

// Returns: Nothing

// Created by Dave Batton on Oct 11, 2003
// Modified by Dave Batton on Apr 23, 2005
//   Updated to use the new Fnd_Wnd methods.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-02 - Host hands the list reference back through Fnd_List_SetLoadedList
// ----------------------------------------------------

#DECLARE($listName_t : Text)

var $formula_t : Text
var $width_i; $height_i : Integer
var $nil_ptr : Pointer


Fnd_List_Init

Fnd_Gen_MenuBar

Fnd.List.loadedListRef:=0
$formula_t:="Fnd_List_SetLoadedList("+Command name(383)+"(\""+$listName_t+"\"))"  // 383 = Load list
EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
Fnd.List.editOneListItems:=Fnd.List.loadedListRef

If (Is a list(Fnd.List.editOneListItems))
	Fnd_Wnd_Type(Movable form dialog box)
	Fnd_Wnd_Title($listName_t)
	FORM GET PROPERTIES("Fnd_List_EditOne"; $width_i; $height_i)
	Fnd_Wnd_OpenWindow($width_i; $height_i)
	DIALOG("Fnd_List_EditOne"; Fnd.List)  // Inside the form, Form is Fnd.List
	CLOSE WINDOW
	
	If (OK=1)
		$formula_t:=Command name(384)+"("+String(Fnd.List.editOneListItems)+";\""+$listName_t+"\")"  // 384 = SAVE LIST
		EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; $formula_t)
		Fnd_List_ListToRecord($listName_t)  // Save the list to the [Fnd_List] table so it can survive a structure update.
	End if 
	
Else 
	Fnd_Gen_BugAlert(Current method name; "\""+$listName_t+"\" is not a valid list name.")
End if 