//%attributes = {"invisible":true,"folder":"Fnd_FCS","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_FCS_ConfirmListExists (List Name) --> Boolean

// Returns True if the list exists in the toolbox

// Access: Shared

// Parameters:
//   $ListName_t : Text : The list name in the Toolbox

// Returns:
//   $listExists_b : Boolean : True - the list exists

// Created by Wayne Stewart (2019-01-08)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($ListName_t : Text)->$listExists_b : Boolean

var $Count_i : Integer

ARRAY LONGINT($ListRefNumbers_ai; 0)
ARRAY TEXT($ListNames_at; 0)

LIST OF CHOICE LISTS($ListRefNumbers_ai; $ListNames_at)

$Count_i:=Count in array($ListNames_at; $ListName_t)

$listExists_b:=($Count_i>0)