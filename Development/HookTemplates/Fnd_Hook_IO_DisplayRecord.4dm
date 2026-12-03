// ----------------------------------------------------
// Project Method: Fnd_Hook_IO_DisplayRecord

// This hook is called just before an input window is displayed.

// Set the window title or position, or specify the input form to use.
// Fnd_Gen_CurrentTable returns the current table.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/io

//Case of 
//	: (Fnd_Gen_CurrentTable=(->[MyTable]))
//		Fnd_Wnd_Title("My record: "+[MyTable]MyNameField)
//		Fnd_Wnd_Type(Plain fixed size window)
//		Fnd_Wnd_CloseBox(False)
//		Fnd_IO_DisplayNavButtons(False)
//End case 

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
