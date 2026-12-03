// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_InputFormButton ($button_t) --> Boolean

// This hook is called when a button on the inherited Fnd_IO_InputForm is clicked.

// Return False to prevent the default action. Fnd_Gen_CurrentTable returns the current table.

// Access: Shared

// Parameters:
//   $button_t : Text : The button that was clicked:
//      "save", "cancel", "first", "previous", "next", "last"

// Returns:
//   $allow_b : Boolean : Allow Foundation to handle the request?

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($button_t : Text)->$allow_b : Boolean

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//If (($button_t="cancel") && (Fnd_Gen_CurrentTable=(->[MyTable])))
//	// Do something special, then prevent the default action.
//	$allow_b:=False
//End if 

$allow_b:=True  // True = let Foundation handle the button normally.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
