//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_PrefFile ($inTableNumber_i : Integer) --> $file_file : 4D.File

// The file holding a table's list definition for this user: its View Options
//   state, named layouts and own formulas. One file per table,
//   "Fnd_Out/<Table>.json", in a folder beside the Fnd_Pref preferences
//   document - a definition is too bulky to sit inside that document. The
//   file may not exist yet.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table

// Returns:
//   $file_file : 4D.File : The table's definition file

// Created by Wayne Stewart (Claude) on 2026-09-20
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$file_file : 4D.File

$file_file:=Folder(Fnd_Gen_GetDatabaseInfo("PrefsFolder"); fk platform path).folder("Fnd_Out").file(Table name($inTableNumber_i)+".json")
