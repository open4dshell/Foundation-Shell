//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_getPrimaryKey (Table Number)--> Integer

// Returns the primary key field for a table

// Access: Shared

// Parameters: 
//   $tableNumber_i : Long : Table Number

// Returns: 
//   $fieldNumber_i : Long : Field Number

// Created by Wayne Stewart (2022-04-18)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($tableNumber_i : Integer)->$fieldNumber_i : Integer

var $tableName_t; $fieldName_t : Text

$tableName_t:=Table name($tableNumber_i)
$fieldName_t:=ds[$tableName_t].getInfo().primaryKey
$fieldNumber_i:=ds[$tableName_t][$fieldName_t].fieldNumber

