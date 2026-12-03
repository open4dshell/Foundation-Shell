// ----------------------------------------------------
// Project Method: Fnd_Hook_Rec_New ($table_ptr) --> Boolean

// This hook is called when the user wants to add a new record.

// Return True to allow Foundation to handle the request; return False to handle it yourself.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The new record's table

// Returns:
//   $allow_b : Boolean : Allow Foundation to handle the request?

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$allow_b : Boolean

//MARK: Example code
// See https://foundation.open4dshell.com/docs/rec

//If ($table_ptr=(->[MyTable]))
//	// Add the record yourself, then prevent Foundation's.
//	$allow_b:=False
//End if 

$allow_b:=True  // True = let Foundation handle it.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
