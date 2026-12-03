// ----------------------------------------------------
// Project Method: Fnd_Hook_Out_ContextMenu ($table_ptr; $selected_es; $clicked_e; $row_i)

// Called when the user right-clicks (or Control-clicks on a Mac) a Foundation output list.

// This method builds the pop-up menu, shows it and acts on the choice. Without this method
//   the list has no contextual menu.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The list's table
//   $selected_es : Object : The highlighted records as an entity selection, empty when none
//   $clicked_e : Object : The entity under the pointer, Null over empty space below the rows
//   $row_i : Integer : The clicked row (1 to the number of rows), 0 over empty space

// Returns: Nothing

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer; $selected_es : Object; $clicked_e : Object; $row_i : Integer)

//MARK: Example code
// See https://foundation.open4dshell.com/docs/out

// To add an item:
//Fnd_Out_ContextMenuAdd("-")  // A separator line
//Fnd_Out_ContextMenuAdd("Archive"; "MyArchiveMethod"; $selected_es.length>0)  // Title, method, enabled?
//   MyArchiveMethod is called with the highlighted records, an entity selection, as its one
//   parameter. It must be shared: Foundation runs it from the component.

// To show no menu:
//If ($table_ptr=(->[MyTable]))
//	Fnd_Out_ContextMenuEnable(False)  // No contextual menu for this table
//End if 

// A row that was not already highlighted has been highlighted alone before this method
//   is called; over empty space nothing is highlighted.
// No classic record of the table is loaded while this method runs, so a record can be
//   saved through ORDA without a lock error. The list is redisplayed when this method returns.

// Foundation's items: New, Edit Record(s), Delete, Show Subset and Omit Subset, each
//   disabled when it does not apply.
Fnd_Out_ContextMenuPrepare

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code

Fnd_Out_ContextMenuExecute  // Shows the menu and runs the item chosen
