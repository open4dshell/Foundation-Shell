//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_UpdateButtons ($list_t : Text)

// Enables or greys an included list's buttons, found by name: <list>-Edit is greyed when
//   no row is highlighted or the rows do not open; <list>-Delete when no row is
//   highlighted or the list is a self-join; <list>-Add when the form's record is not saved
//   yet, or rows cannot be added to the list. A button the form does not have is ignored.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// Wayne Stewart (Claude), 2026-12-15 - Renamed from Fnd_Incl_SetButtons
// ----------------------------------------------------

#DECLARE($list_t : Text)

var $state_o : Object
var $highlighted_b : Boolean

$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	If ($state_o.highlighted#Null)
		$highlighted_b:=($state_o.highlighted.length>0)
	End if

	OBJECT SET ENABLED(*; "Edit"; ($highlighted_b && (Fnd_Incl_OpenMode($state_o)#"none")))
	OBJECT SET ENABLED(*; "Delete"; ($highlighted_b && Not(Bool($state_o.selfJoin))))
	OBJECT SET ENABLED(*; "Add"; (Not(Is new record(Table(Num($state_o.parentTable))->)) && (Fnd_Incl_ParentKey($state_o)#Null)))
End if
