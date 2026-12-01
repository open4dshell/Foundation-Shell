//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Dict","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Dict_SetPointer (dict ID; key; pointer)

// Assigns a pointer value to a dictionary given a key

// Access: Shared

// Parameters: 
//   $dictionary_i : Longint : Dictionary ID
//   $key_t : Text : Key name
//   $value_ptr : Pointer : Pointer to store

// Returns: Nothing

// Created by Rob Laveaux
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($dictionary_i : Integer; $key_t : Text; $value_ptr : Pointer)

var $tableNum_i; $fieldNum_i : Integer
var $variableName_t : Text


// Convert the pointer to a text
RESOLVE POINTER($value_ptr; $variableName_t; $tableNum_i; $fieldNum_i)
$variableName_t:=$variableName_t+";"+String($tableNum_i)+";"+String($fieldNum_i)

Fnd_Dict_SetValue($dictionary_i; $key_t; $variableName_t; Is pointer)
