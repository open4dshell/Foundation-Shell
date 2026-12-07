//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Shell","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Shell_GetFndObject --> ReturnType

// Returns a copy of the Fnd object

// Access: Shared

// Returns: 
//   $Fnd : Object : The Fnd objects

// Created by Wayne Stewart (2023-04-24)
// ----------------------------------------------------

#DECLARE()->$Fnd : Object

Fnd_Init

$Fnd:=OB Copy(Fnd)