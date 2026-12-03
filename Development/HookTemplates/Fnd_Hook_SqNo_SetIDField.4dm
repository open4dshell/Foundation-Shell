// ----------------------------------------------------
// Project Method: Fnd_Hook_SqNo_SetIDField ($table_ptr) --> Pointer

// Foundation's Sequence Number routines (specifically the Fnd_SqNo_SetRecordID method) assume
//   the first field for every table is the table's key field.

// If this is not the case, show Foundation any table's key field here. The key field must be a
//   long integer and must be indexed. Return a nil pointer to use the first field of the table.

// Access: Shared

// Parameters:
//   $table_ptr : Pointer : The table in question

// Returns:
//   $keyField_ptr : Pointer : A pointer to the table's key field

// Created by Foundation on {{date}}.
//   Foundation calls this hook. Put your code between the markers; the rest may be updated.
//   Keep it shared: Foundation calls it from the component.
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$keyField_ptr : Pointer

//MARK: Example code
// See https://foundation.open4dshell.com/docs/sqno

//Case of 
//	: ($table_ptr=(->[MyTable]))
//		$keyField_ptr:=->[MyTable]ID  // Needed only when the key is not the first field created
//End case 

//MARK:- Your code
//▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼▼



//▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲▲
//MARK:- End of your code
