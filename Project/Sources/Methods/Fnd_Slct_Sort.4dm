//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_Sort ({$column_i {; $column_i ...}})

// Sets the order the next Select dialog opens in. Each number is a column, counted
//   from 1 in the order Fnd_Slct_AddField added them (or the default fields); a
//   negative number sorts that column descending. The first number is the main sort, and
//   the sort arrow shows on its column. With no parameter the dialog opens in the
//   table's own order. The user's click on a header still replaces the sort with that
//   column alone. Call it before Fnd_Slct_Record, which forgets it when the dialog closes.

// ```
//   Fnd_Slct_Sort(2; -1)  // Column 2 ascending, then column 1 descending
// ```

// Access: Shared

// Parameters:
//   $1 : Integer : A column number, negative for descending (optional)
//   $2..N : Integer : Further columns to sort by, as many as wanted

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

// ==== BEGIN COMPILER DECLARATION BLOCK
// ---- 4D 20 R3 and later
#DECLARE($column_i : Integer;  ...  : Integer)
// ---- 4D 20 R2 and earlier
//C_LONGINT($1; ${2})
//var $column_i : Integer
//$column_i:=$1
// ==== END COMPILER DECLARATION BLOCK

var $numberOfParameters_i; $i; $number_i : Integer
var $columns_c : Collection

Fnd_Slct_Init

$numberOfParameters_i:=Count parameters

$columns_c:=New collection
If ($numberOfParameters_i>=1)
	$columns_c.push($column_i)
End if 
For ($i; 2; $numberOfParameters_i)
	$columns_c.push(${$i})
End for 

Fnd.Slct.sort:=New collection

For each ($number_i; $columns_c)
	If ($number_i=0)
		Fnd_Gen_BugAlert("Fnd_Slct_Sort"; "A column number of 0 is ignored: columns are counted from 1, negative for descending.")
	Else 
		Fnd.Slct.sort.push($number_i)
	End if 
End for each 
