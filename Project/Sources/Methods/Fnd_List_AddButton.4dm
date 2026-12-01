//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_AddButton (label)

// Allows the developer to add an additional button to the Choice List dialog.

// Access: Shared

// Parameters: 
//   $label_t : Text : The new button's label

// Returns: Nothing

// Created by Dave Batton on Apr 5, 2005

// Mod by Wayne Stewart, (2019-11-13) - Modify to use Fnd.List object

// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($label_t : Text)

Fnd_List_Init

Fnd.List.NewButtonLabel:=$label_t

