// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_InputFormMethod

// This hook is called from the Fnd_IO_InputFormMethod method during all
//   input form events.

// Fnd_Gen_CurrentTable (or 4D's Current form table) returns the current table;
// 4D's Form event code returns the current form event.
// On Validate is sent to Fnd_Hook_IO_OnValidate by Foundation; do not handle it here.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//If ((Form event code=On Load) && (Fnd_Gen_CurrentTable=(->[MyTable])))
//	// Set up the form here.
//End if 

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
