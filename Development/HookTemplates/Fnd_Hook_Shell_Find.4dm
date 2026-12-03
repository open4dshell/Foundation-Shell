// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_Find

// This hook is called when the Find command is chosen, from the toolbar or the menu.

// Add the fields to search. Foundation then displays its Find dialog, or 4D's Query
//   Editor if Option (Alt on Windows) was held down when the command was chosen.

// $currentTable_ptr is the table in use, and $option_b is True if Option was held down.

// A method you name in Fnd_Find_AddCustom must be shared ("Shared by components and
//   host database"): Foundation runs it from the component, which cannot see a method that is not.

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
// See https://foundation.open4dshell.com/docs/find

//Case of 
//	: ($option_b)
//		// 4D's Query Editor needs no setup.
//		
//	: ($currentTable_ptr=(->[MyTable]))
//		ARRAY POINTER($nameFields_aptr; 2)  // A local array lasts until the dialog has closed.
//		$nameFields_aptr{1}:=->[MyTable]FirstName
//		$nameFields_aptr{2}:=->[MyTable]LastName
//		Fnd_Find_AddMultiField(->$nameFields_aptr; "Any name")
//		Fnd_Find_AddSeparator
//		Fnd_Find_AddTable($currentTable_ptr)
//		Fnd_Find_AddCustom("My Search"; "MyMethod")
//End case 

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code

If ($doAction_b)
	If ($option_b)
		Fnd_Menu_QueryEditor(True)  // Display 4D's Query Editor; True skips the Query Editor hook.
	Else 
		Fnd_Find_Display  // Display Foundation's Find dialog.
	End if 
End if 
