//%attributes = {"invisible":true,"preemptive":"capable","folder":"Fnd_Reltd","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Reltd_Pointers ($kind_t : Text; $tableNum_i : Integer; $pointers_ptr : Pointer) --> $count_i : Integer

// Fills a pointer array with one side of the relation map in Storage.Fnd.Reltd
//   for a table: "one" gives the primary keys this table's foreign keys point
//   to, "many" the foreign keys in other tables that point to this table.

// Access: Private

// Parameters:
//   $kind_t       : Text    : "one" or "many"
//   $tableNum_i   : Integer : The table number
//   $pointers_ptr : Pointer : A pointer array to fill

// Returns:
//   $count_i : Integer : The number of pointers

// Created by Wayne Stewart (Claude) (2026-11-09)
//     FND-35: replaces <>Fnd_Reltd_One_aptr and <>Fnd_Reltd_Many_aptr
// ----------------------------------------------------

#DECLARE($kind_t : Text; $tableNum_i : Integer; $pointers_ptr : Pointer)->$count_i : Integer

var $entries_c : Collection
var $entry_o : Object
var $i_i : Integer

Fnd_Reltd_Init

$entries_c:=Storage.Fnd.Reltd[$kind_t][$tableNum_i]
$count_i:=$entries_c.length

ARRAY POINTER($pointers_ptr->; $count_i)
For ($i_i; 1; $count_i)
	$entry_o:=$entries_c[$i_i-1]
	$pointers_ptr->{$i_i}:=Field($entry_o.table; $entry_o.field)
End for 
