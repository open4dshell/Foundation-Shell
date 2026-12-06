//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ButtonMethod ({$formEvent_o : Object})

// The object method of an included list's buttons. Call it, alone, from the button's
//   object method. The button's name says what it does: Add adds a row (Fnd_Incl_AddRow),
//   Edit opens the highlighted row (Fnd_Incl_EditRow) and Delete deletes the highlighted
//   rows (Fnd_Incl_DeleteRow). Fnd_Incl enables and greys the buttons as the highlighted
//   rows change.

// To test a button from code, pass the event it would receive, such as
//   New object("code"; On Clicked; "objectName"; "Add"). Call it in the list's subform,
//   with EXECUTE METHOD IN SUBFORM: the list is the one in that subform.

// Access: Shared

// Parameters:
//   $formEvent_o : Object : The event to act on, as FORM Event returns it; the current event if omitted (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart, 2026-12-07 - Optional form event parameter, so a button can be tested from code
// ----------------------------------------------------

#DECLARE($formEvent_o : Object)

If (Count parameters=0)
	$formEvent_o:=FORM Event
End if 

If ($formEvent_o.code=On Clicked)
	
	Case of 
		: ($formEvent_o.objectName="Edit")
			Fnd_Incl_EditRow(String(Form.list))
			
		: ($formEvent_o.objectName="Add")
			Fnd_Incl_AddRow(String(Form.list))
			
		: ($formEvent_o.objectName="Delete")
			Fnd_Incl_DeleteRow(String(Form.list))
			
	End case 
End if 
