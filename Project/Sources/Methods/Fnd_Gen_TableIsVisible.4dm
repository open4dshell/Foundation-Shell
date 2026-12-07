//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_TableIsVisible (Table pointer or number) --> Boolean

// Returns TRUE if table $1-> is visible

// Access: Shared

// Parameters: 
//   $Table_v : Pointer : the pointer to a table OR table number

// Returns: 
//   $visibleTable_b : Boolean : True = Visible table

// Created by Doug Hall (20030617)

// ----------------------------------------------------

#DECLARE($Table_v : Variant)->$visibleTable_b : Boolean

var $isInvisible_b : Boolean

GET TABLE PROPERTIES($Table_v; $isInvisible_b)

$visibleTable_b:=Not($isInvisible_b)

