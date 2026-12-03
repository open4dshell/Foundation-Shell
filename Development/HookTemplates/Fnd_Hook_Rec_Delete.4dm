// ----------------------------------------------------
// Project Method: Fnd_Hook_Rec_Delete --> Boolean

// This hook is called before Foundation attempts to delete any records.

// Return True to allow Foundation to display a warning and delete the records; return False to
//   handle the process yourself. Fnd_Gen_CurrentTable returns the table in use, and the "UserSet"
//   set contains the records the user wants to delete.

// Access: Shared

// Parameters: None

// Returns:
//   $allow_b : Boolean : Allow Foundation to handle the request?

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE()->$allow_b : Boolean

//MARK: Example code
// See https://foundation.open4dshell.com/docs/rec

//If (Fnd_Gen_CurrentTable=(->[MyTable]))
//	// Handle the deletion yourself, then prevent Foundation's.
//	$allow_b:=False
//End if 

$allow_b:=True  // True = let Foundation display the warning and delete the records.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
