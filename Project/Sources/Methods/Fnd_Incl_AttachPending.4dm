//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_AttachPending ({$list_t : Text})

// Finishes attaching an included list whose subform was on a page not shown when
//   Fnd_Incl_Attach ran: sets the list up, adds the columns given to Fnd_Incl_Attach and
//   Fnd_Incl_AddColumn meanwhile, and fills it. With no list named, does that for every
//   list on the input form that is waiting. Called by Fnd_IO_InputFormMethod when the form
//   changes page, and by the subform's form method when it loads. Shared only because
//   EXECUTE METHOD IN SUBFORM requires it.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $name_t : Text
var $pending_o; $added_o : Object

Case of
	: (Count parameters=0)  // On the input form: every list waiting
		If (Form#Null)
			If (Form.Fnd_Incl#Null)
				For each ($name_t; Form.Fnd_Incl)
					If (Form.Fnd_Incl[$name_t].pending#Null)
						EXECUTE METHOD IN SUBFORM($name_t; "Fnd_Incl_AttachPending"; *; $name_t)
					End if
				End for each
			End if
		End if

	: (Not(Fnd_Incl_InSubform($list_t)))
		EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_AttachPending"; *; $list_t)

	: (Form.pending#Null)
		$pending_o:=Form.pending
		Form.pending:=Null  // Before AttachIn, so the page change and the subform's load do it once
		Fnd_Incl_AttachIn($list_t; $pending_o.new; $pending_o.columns)
		For each ($added_o; $pending_o.added)
			Fnd_Incl_AddColumnIn($list_t; $added_o.field; $added_o.given)
		End for each
End case
