//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_AttachIn ($list_t : Text; $new_b : Boolean; $columns_c : Collection)

// The part of Fnd_Incl_Attach that runs in the list's subform, Fnd_Incl_List, whose Form
//   is the list's state: sets up the listbox, puts its columns back or clears them for a
//   new relation, adds the given columns, shows the buttons the options name, and fills
//   the list. Shared only because EXECUTE METHOD IN SUBFORM requires it.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name
//   $new_b : Boolean : True for a new list or a new relation path
//   $columns_c : Collection : The columns given to Fnd_Incl_Attach, or Null

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text; $new_b : Boolean; $columns_c : Collection)

var $buttons_t; $button_t : Text
var $i; $width_i; $height_i; $left_i : Integer
var $state_o : Object
var $field_v : Variant
var $any_b : Boolean

Fnd_Incl_Init

$state_o:=Form  // Fnd_Incl_Attach gave the container the list's state

// 4D's own auto-resizing squeezes the columns as the window narrows:
//   Fnd_Incl_FillLastColumn lays them out instead
LISTBOX SET PROPERTY(*; "List"; lk resizing mode; lk manual)
// The list sorts its own rows, so an Option-click can show the filter without sorting
LISTBOX SET PROPERTY(*; "List"; lk sortable; lk no)

Fnd_Incl_FilterHide($list_t)

If ($new_b)
	If (LISTBOX Get number of columns(*; "List")>0)
		LISTBOX DELETE COLUMN(*; "List"; 1; LISTBOX Get number of columns(*; "List"))
	End if
Else
	// DIALOG shows the form again for each record, so its listbox is a fresh one
	If (LISTBOX Get number of columns(*; "List")=0)
		For ($i; 1; $state_o.columns.length)
			Fnd_Incl_InsertColumn($list_t; $state_o.columns[$i-1]; $i)
		End for
	End if
End if

// The buttons the options name, in a row under the list
$buttons_t:=" "+Lowercase(String($state_o.options.buttons))+" "
OBJECT GET SUBFORM CONTAINER SIZE($width_i; $height_i)
$left_i:=0
For each ($button_t; New collection("Add"; "Edit"; "Delete"))
	If (Position(" "+Lowercase($button_t)+" "; $buttons_t)>0)
		OBJECT SET COORDINATES(*; $button_t; $left_i; $height_i-22; $left_i+28; $height_i)
		OBJECT SET VISIBLE(*; $button_t; True)
		$left_i:=$left_i+28
		$any_b:=True
	Else
		OBJECT SET VISIBLE(*; $button_t; False)
	End if
End for each
OBJECT SET COORDINATES(*; "List"; 0; 0; $width_i; $height_i-Choose($any_b; 26; 0))

If ($columns_c#Null)
	For each ($field_v; $columns_c)
		Fnd_Incl_AddColumnIn($list_t; $field_v; New object)
	End for each
End if

Fnd_Incl_Load($list_t)
Fnd_Incl_FillLastColumn($list_t)
$state_o.attached:=True  // Fnd_Incl_Attach keeps the work for later when this never runs
