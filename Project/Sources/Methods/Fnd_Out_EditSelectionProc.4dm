//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_EditSelectionProc ($tableNumber_i; $keys_c{; $listWindow_i})

// Process body started by Fnd_Out_EditSelection: opens each record whose primary key is in
//   the collection for editing, one after another.

// Access: Private

// Parameters:
//   $tableNumber_i : Integer : The table's number
//   $keys_c : Collection : The primary keys of the records to edit
//   $listWindow_i : Integer : Window of the Fnd_Out list to tell about each save, 0 for none (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-21
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer; $keys_c : Collection; $listWindow_i : Integer)

var $dataClass_o : Object
var $selection_es : Object
var $table_ptr : Pointer
var $row_i; $processNumber_i; $timeout_i : Integer

$table_ptr:=Table($tableNumber_i)
$dataClass_o:=ds[Table name($tableNumber_i)]
$selection_es:=$dataClass_o.query(($dataClass_o.getInfo().primaryKey+" in :1"); $keys_c)

// Fnd_IO_DisplayRecord needs a classic current record, as in Fnd_Out_EditRecord.
USE ENTITY SELECTION($selection_es)

For ($row_i; 1; $selection_es.length)
	GOTO SELECTED RECORD($table_ptr->; $row_i)
	$processNumber_i:=Fnd_IO_DisplayRecord(New object("tableNumber"; $tableNumber_i; "listWindow"; $listWindow_i))
	UNLOAD RECORD($table_ptr->)

	// Wait for this record's window before opening the next. Fnd_Wnd_OpenWindow offsets a
	//   stacked window only from windows already open, so launching them all at once puts
	//   every window in the same place.
	$timeout_i:=Tickcount+(60*3)
	While (($processNumber_i>0) && (Fnd_Wnd_GetProcessWindowRef($processNumber_i)=0) && (Tickcount<$timeout_i))
		DELAY PROCESS(Current process; 2)
	End while

End for 
