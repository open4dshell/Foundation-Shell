//%attributes = {"invisible":true,"shared":true}
// ----------------------------------------------------
// Project Method: Fnd_Shell_DoesMethodExist ($methodName_t) --> Longint

// Replaces call to the old plugin which was deprecated in V14

// Access: Shared

// Parameters:
//   $methodName_t : Text : $methodName_t

// Returns:
//   $methodExists_i : Longint : -> 1 if method exists

// Created by Walt Nelson on July 17, 2014:
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------


#DECLARE($methodName_t : Text)->$methodExists_i : Integer

var $exists_b : Boolean

ARRAY TEXT($arrNames; 0)

METHOD GET NAMES($arrNames; $methodName_t; *)  // * means get the host methods
$exists_b:=(Size of array($arrNames)>0)

$methodExists_i:=Num($exists_b)