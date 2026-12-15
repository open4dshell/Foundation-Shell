//%attributes = {"invisible":true,"folder":"Fnd_Grid","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Grid_PrimaryKey (Table Number)--> Integer

// Returns the primary key field for a table

// Access: Private

// Parameters: 
//   $tableNumber_i : Long : Table Number

// Returns: 
//   $fieldNumber_i : Long : Field Number

// Created by Wayne Stewart (2022-04-18)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// Wayne Stewart (Claude), 2026-12-15 - Moved from Fnd_Out_getPrimaryKey
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer)->$fieldNumber_i : Integer

var $tableName_t; $fieldName_t : Text

$tableName_t:=Table name($tableNumber_i)
$fieldName_t:=ds[$tableName_t].getInfo().primaryKey
$fieldNumber_i:=ds[$tableName_t][$fieldName_t].fieldNumber

