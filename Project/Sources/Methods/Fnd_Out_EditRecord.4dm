//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_EditRecord ($row_i)

// Opens the record in the given row of the output list for editing, in the list's own window,
//   as a double-click does.

// Access: Shared

// Parameters:
//   $row_i : Integer : The row to edit, 1 to the number of rows in the list

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-21
// ----------------------------------------------------

#DECLARE($row_i : Integer)

var $listData_es : Object

// The USE ENTITY SELECTION / GOTO SELECTED RECORD mix is legitimate:
//   Fnd_IO_DisplayRecord below needs a classic current record, and this is
//   the only way to point it at whatever record was chosen in the
//   entity-selection-backed listbox.
$listData_es:=Form.listData
USE ENTITY SELECTION($listData_es)
GOTO SELECTED RECORD(Fnd_Gen_CurrentTable->; $row_i)
Fnd_IO_DisplayRecord(Fnd_Gen_CurrentTable)
UNLOAD RECORD(Fnd_Gen_CurrentTable->)
