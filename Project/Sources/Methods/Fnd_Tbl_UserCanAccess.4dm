//%attributes = {"invisible":true,"shared":true,"preemptive":"capable","folder":"Fnd_Tbl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Tbl_UserCanAccess (table pointer) --> boolean

// Returns TRUE if the current user can access table $1->

// Access: Shared

// Parameters: 
//   $table_ptr : Pointer : Table pointer

// Returns: 
//   $mayAccess_b : Type : Description

// Created by Doug Hall (20030617)
// ----------------------------------------------------

#DECLARE($table_ptr : Pointer)->$mayAccess_b : Boolean

var $tableNum_i : Integer

Fnd_Tbl_Init  // Make certain the access map has been built

$tableNum_i:=Table($table_ptr)
$mayAccess_b:=Bool(Storage.Fnd.Tbl.userCanAccess[$tableNum_i])