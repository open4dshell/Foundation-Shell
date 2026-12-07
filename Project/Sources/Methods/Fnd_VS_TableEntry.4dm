//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_VS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_VS_TableEntry ($tableNumber_i : Integer) --> Object

// Returns the table's entry in Storage.Fnd.VS.tables: {number; name; fields},
//   where fields is a collection of {number; name} for the table's valid fields,
//   in field-number order. Null when the table is not in the virtual structure.
// Writes to the entry go inside Use (Storage.Fnd.VS).

// Access: Private

// Parameters:
//   $tableNumber_i : Integer : A table number

// Returns:
//   $entry_o : Object : Its entry in Storage.Fnd.VS.tables, or Null

// Created by Wayne Stewart (Claude) on 2026-11-10 - FND-35
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer)->$entry_o : Object

$entry_o:=Storage.Fnd.VS.tables.query("number = :1"; $tableNumber_i).first()
