//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_CommandDialog

// Displays the Admin dialog.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Dave Batton on Sep 19, 2003
// Modified by Dave Batton on Apr 23, 2005
//   Updated to use the new Fnd_Wnd_Type method.
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-14 - Ignores an out-of-range choice (Cancel raised -10712)
// ----------------------------------------------------

var $element_i : Integer
var $pairs_c : Collection
var $i : Integer
ARRAY TEXT($commands_at; 0)

Fnd_List_Init
Fnd.List.dialogShown:=True  // Tells the caller of a hook that the dialog has been shown.

Fnd_Wnd_Type(Movable dialog box)
If ((String(Fnd.List.sortOrder)="asc") || (String(Fnd.List.sortOrder)="desc"))  // Keep each method with its command while sorting.
	$pairs_c:=New collection
	For ($i; 0; Fnd.List.Commands.length-1)
		$pairs_c.push(New object("command"; Fnd.List.Commands[$i]; "method"; Fnd.List.Methods[$i]))
	End for 
	$pairs_c:=$pairs_c.orderBy("command "+String(Fnd.List.sortOrder))
	Fnd.List.Commands:=$pairs_c.extract("command")
	Fnd.List.Methods:=$pairs_c.extract("method")
End if 

COLLECTION TO ARRAY(Fnd.List.Commands; $commands_at)
$element_i:=Fnd_List_ChoiceList(""; ->$commands_at)

If ((OK=1) & ($element_i>0) & ($element_i<=Fnd.List.Methods.length))
	EXECUTE METHOD("Fnd_Host_ExecuteFormula"; *; String(Fnd.List.Methods[$element_i-1]))  // The choice list reports 1-based, the collection is 0-based.
End if 
