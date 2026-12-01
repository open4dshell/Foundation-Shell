//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_List ($list_t : Text) --> $state_o : Object

// Returns the state of an included list on the current form, or Null when no list of
//   that name is attached. The object is the list's own, so it is always current;
//   treat it as read-only. Its properties:

// ```
//   records      Entity selection  The rows shown, after sort
//   highlighted  Entity selection  The highlighted rows
//   currentItem  Entity            The row under the cursor, or Null
//   position     Integer           Its row number, 0 if none
//   relation     Text              The relation path the list is attached to
//   list         Text              The list's name
// ```

// It is the Form of the list's subform, Fnd_Incl_List, whose listbox binds to it.

// Access: Shared

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns:
//   $state_o : Object : The list's state, or Null

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text)->$state_o : Object

Case of
	: (Fnd_Incl_InSubform($list_t))
		$state_o:=Form  // In the list's subform, Form is the state
	: (Form=Null)
	: (Form.Fnd_Incl#Null)
		$state_o:=Form.Fnd_Incl[$list_t]  // On the input form
End case
