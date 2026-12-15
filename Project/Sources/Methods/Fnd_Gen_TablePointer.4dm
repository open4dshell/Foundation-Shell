//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Gen","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Gen_TablePointer ($table_v : Variant) --> $table_ptr : Pointer

// Returns a pointer to a table, from a table pointer, a table name or a table
//   number. A name is matched without regard to case. When the table cannot be
//   found it raises Fnd_Gen_BugAlert and returns a nil pointer.

// ```
//   $table_ptr:=Fnd_Gen_TablePointer("Customers")
//   $table_ptr:=Fnd_Gen_TablePointer(3)
// ```

// Access: Shared

// Parameters:
//   $table_v : Variant : A table pointer, a table name (Text) or a table number

// Returns:
//   $table_ptr : Pointer : The table, or a nil pointer if there is no such table

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($table_v : Variant)->$table_ptr : Pointer

var $i; $lastTable_i; $tableNum_i : Integer
var $given_t : Text
var $nil_ptr : Pointer  // Never assigned, so nil

$tableNum_i:=0

Case of
	: (Value type($table_v)=Is pointer)
		$table_ptr:=$table_v
		If (Not(Is nil pointer($table_ptr)))
			$tableNum_i:=Table($table_ptr)  // A pointer to a field gives its table
		End if

	: (Value type($table_v)=Is text)
		$given_t:=$table_v
		$lastTable_i:=Fnd_Shell_CommandWrapper("Get last table number")  // Renamed in 20 R10
		For ($i; 1; $lastTable_i)
			If (($tableNum_i=0) && Is table number valid($i))
				If (Compare strings(Table name($i); $given_t; sk case insensitive)=0)  // Not =, which honours @
					$tableNum_i:=$i
				End if
			End if
		End for

	: ((Value type($table_v)=Is real) | (Value type($table_v)=Is longint))
		$given_t:=String(Num($table_v))
		If (Is table number valid(Num($table_v)))
			$tableNum_i:=Num($table_v)
		End if
End case

If ($tableNum_i>0)
	$table_ptr:=Table($tableNum_i)
Else
	$table_ptr:=$nil_ptr
	Fnd_Gen_BugAlert("Fnd_Gen_TablePointer"; "There is no table for \""+$given_t+"\".")
End if
