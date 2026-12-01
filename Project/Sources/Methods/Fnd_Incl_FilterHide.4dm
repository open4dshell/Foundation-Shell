//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterHide ({$list_t : Text})

// Hides an included list's filter panel and clears its filter, reloading the list when the
//   filter was narrowing it. With no list named, does that for every list on the input
//   form, as when the form changes page. Called by the panel's close glyph, by
//   Fnd_Incl_FilterShow and Fnd_Incl_AttachIn, and by Fnd_IO_InputFormMethod. Shared only
//   because EXECUTE METHOD IN SUBFORM requires it.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $name_t : Text
var $state_o : Object
var $narrowing_b : Boolean

Case of
	: (Count parameters=0)  // On the input form: every list
		If (Form#Null)
			If (Form.Fnd_Incl#Null)
				For each ($name_t; Form.Fnd_Incl)
					EXECUTE METHOD IN SUBFORM($name_t; "Fnd_Incl_FilterHide"; *; $name_t)
				End for each
			End if
		End if

	: (Not(Fnd_Incl_InSubform($list_t)))
		EXECUTE METHOD IN SUBFORM($list_t; "Fnd_Incl_FilterHide"; *; $list_t)

	Else
		$state_o:=Form
		If ($state_o.filter#Null)
			$narrowing_b:=(Fnd_Incl_FilterQuery($state_o.filter)#Null)
			$state_o.filter:=Null
			If ($narrowing_b)
				Fnd_Incl_Load($list_t)
			End if
		End if

		OBJECT SET VISIBLE(*; "Filter_@"; False)
		OBJECT SET VALUE("Filter_Text"; "")
		OBJECT SET VALUE("Filter_Num"; 0)
		OBJECT SET VALUE("Filter_Date"; !00-00-00!)
End case
