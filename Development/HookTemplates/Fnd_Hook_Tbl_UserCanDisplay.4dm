// ----------------------------------------------------
// Project Method: Fnd_Hook_Tbl_UserCanDisplay ($table_ptr) --> Boolean

// Foundation asks this once per table when the shell starts (Fnd_Tbl_CreateAccessArray) and
//   keeps the answers. Fnd_Tbl_UserCanAccess returns them, and the Find Related routines skip the
//   tables the user may not see.

// Return False to hide a table from the current user.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The table in question

// Returns:
//   $canDisplay_b : Boolean : May the current user display this table?

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$canDisplay_b : Boolean

//MARK: Example code
// See https://foundation.open4dshell.com/docs/tbl

//If ($table_ptr=(->[MyTable]))
//	$canDisplay_b:=(Current user="Designer")  // Hide it from everyone but the designer
//End if 

$canDisplay_b:=True  // Every table, for every user.

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
