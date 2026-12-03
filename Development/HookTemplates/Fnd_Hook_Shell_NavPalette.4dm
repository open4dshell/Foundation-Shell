// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_NavPalette

// This hook is called each time the Navigation Palette command is
//   selected from the Tools menu.

// Specify the buttons to display on the Navigation Palette,
//   or do nothing, and Foundation will display the visible tables.

// A method you name in Fnd_Nav_AddButtonMethod must be shared ("Shared by components and
//   host database"): Foundation runs it from the component, which cannot see a method that is not.

// Access: Shared

// Parameters: None

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

//MARK: Example code
// See https://foundation.open4dshell.com/docs/nav

//Fnd_Nav_AddButtonTable(->[MyTable])
//Fnd_Nav_AddButtonMethod("MyMethod"; "My Button Title")
//Fnd_Nav_AddButtonMethod("MyMethod"; "My Button Title"; 0x00FFFFFF; 0x00336699)  // White text on blue

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code

Fnd_Nav_Display  // Display the Navigation Palette.
