// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_Sort

// This hook is called when the Sort command is chosen, from the toolbar or the menu.

// Add the fields to sort by. Foundation then displays its Sort dialog, or 4D's Order By
//   editor if Option (Alt on Windows) was held down when the command was chosen.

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

//MARK: Example code
// See https://foundation.open4dshell.com/docs/sort

//Case of 
//	: ($option_b)
//		// 4D's Order By editor needs no setup.
//		
//	: ($currentTable_ptr=(->[MyTable]))
//		Fnd_Sort_AddTable($currentTable_ptr)
//		Fnd_Sort_AddSeparator
//		Fnd_Sort_AddField(->[MyOtherTable]MyField)
//End case 

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code

If ($doAction_b)
	If ($option_b)
		Fnd_Menu_SortOrderEditor  // Display 4D's Order By editor.
	Else 
		Fnd_Sort_Display  // Display Foundation's Sort dialog.
	End if 
End if 
