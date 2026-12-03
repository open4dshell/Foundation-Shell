// ----------------------------------------------------
// Project Method: Fnd_Hook_Shell_Quit --> Boolean

// This hook is called when quitting the database, just before Foundation calls QUIT 4D.

// Return True to allow Foundation to quit the application normally; return False to abort the
//   quit. This is a good place to clear or reset any variables so they are fresh when you relaunch
//   the database during development without actually quitting 4D.

// Access: Shared

// Parameters: None

// Returns:
//   $quitIsOK_b : Boolean : Allow Foundation to quit?

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE()->$quitIsOK_b : Boolean

$quitIsOK_b:=True  // True = allow the application to quit.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
