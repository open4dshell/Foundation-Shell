// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_QueryEditor

// This hook is called when the Query Editor command is chosen, from the toolbar or the menu.

// Your code runs first. Foundation then displays 4D's Query Editor for the current table,
//   or its own Find dialog if Option (Alt on Windows) was held down when the command was chosen.

// $currentTable_ptr is the table in use, and $option_b is True if Option was held down.

// Set $doAction_b to False in your code to stop Foundation's action, for instance
//   to show your own dialog instead.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

// Set by Foundation for your code.
var $option_b : Boolean
var $doAction_b : Boolean
var $currentTable_ptr : Pointer

$option_b:=Macintosh option down  // Also works for the Windows Alt key.
$currentTable_ptr:=Fnd_Gen_CurrentTable
$doAction_b:=True  // Foundation's action, after your code, runs while this is True.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code

If ($doAction_b)
	If ($option_b)
		Fnd_Find_Display  // Display Foundation's Find dialog.
	Else 
		QUERY($currentTable_ptr->)  // DO NOT call Fnd_Menu_QueryEditor here: it would loop forever.
	End if 
End if 
