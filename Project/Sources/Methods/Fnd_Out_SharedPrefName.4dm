//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SharedPrefName ({$inTableNumber_i : Integer}) --> $prefName_t : Text

// Returns the name of the shared preference that holds a table's shared
//   layouts: Fnd_Out_<Table>SharedLayouts. Without a table number, the current
//   table (Fnd.out.currentTable).

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table (optional, default the current table)

// Returns:
//   $prefName_t : Text : The preference name, for Fnd_Pref_Shared

// Created by Wayne Stewart (Claude) on 2026-10-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$prefName_t : Text

var $tableNumber_i : Integer

$tableNumber_i:=Choose(Count parameters>=1; $inTableNumber_i; Fnd.out.currentTable)

$prefName_t:="Fnd_Out_"+Fnd_Text_Capitalize(Table name($tableNumber_i))+"SharedLayouts"
