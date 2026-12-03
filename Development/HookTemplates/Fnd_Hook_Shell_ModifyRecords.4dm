// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_ModifyRecords

// This hook is called when the Modify Records command is chosen.

// Your code runs first. Foundation then displays the Modify Records dialog.

// $currentTable_ptr is the table in use.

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
var $doAction_b : Boolean
var $currentTable_ptr : Pointer

$currentTable_ptr:=Fnd_Gen_CurrentTable
$doAction_b:=True  // Foundation's action, after your code, runs while this is True.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code

If ($doAction_b)
	Fnd_Rec_Modify  // Display the Modify Records dialog.
End if 
