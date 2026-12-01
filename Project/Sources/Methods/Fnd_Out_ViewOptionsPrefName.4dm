//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_ViewOptionsPrefName ($inTableNumber_i : Integer) --> $prefName_t : Text

// Builds the Fnd_Pref name that holds a table's View Options column
//   configuration (widths/positions and the visible set). Factored out so
//   Fnd_Out_OpenDialog (reads it) and Fnd_Out_ViewOptionsToListBox (writes
//   it) can't drift apart.

// Access: Private

// Parameters:
//   $inTableNumber_i : Integer : The table the configuration belongs to

// Returns:
//   $prefName_t : Text : The Fnd_Pref name, e.g. "Fnd_Out_CustomerDefault"

// Created by Wayne Stewart (Claude) on 2026-09-15
// ----------------------------------------------------

#DECLARE($inTableNumber_i : Integer)->$prefName_t : Text

$prefName_t:="Fnd_Out_"+Fnd_Text_Capitalize(Table name($inTableNumber_i))+"Default"
