//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_List","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_List_DoesListExist (List Name) -> Boolean

// Checks if a list exists

// Access: Shared

// Parameters:
//   $ListName_t : Text : A choice list defined in the List Editor

// Returns:
//   $listExists_b : Boolean : True = The list exists

// Created by Wayne Stewart (2021-04-13)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($ListName_t : Text)->$listExists_b : Boolean



ARRAY LONGINT($numsArray_ai; 0)
ARRAY TEXT($namesArray_at; 0)


LIST OF CHOICE LISTS($numsArray_ai; $namesArray_at)

$listExists_b:=(Find in array($namesArray_at; $ListName_t)#-1)
