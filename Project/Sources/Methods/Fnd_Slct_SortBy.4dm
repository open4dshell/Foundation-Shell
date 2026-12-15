//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SortBy ($columns_c : Collection) --> $sortBy_t : Text

// The ORDA orderBy text for the opening sort declared with Fnd_Slct_Sort, over the
//   columns the dialog is showing: "path asc, path2 desc". A column number the dialog
//   has no column for raises a bug alert and is left out. Empty when no sort was declared.

// Access: Private

// Parameters:
//   $columns_c : Collection : The dialog's columns, as Fnd_Grid_ColumnDef builds them

// Returns:
//   $sortBy_t : Text : The orderBy text, or empty

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($columns_c : Collection)->$sortBy_t : Text

var $number_i; $index_i : Integer

Fnd_Slct_Init

For each ($number_i; Fnd.Slct.sort)
	$index_i:=Abs($number_i)
	If ($index_i<=$columns_c.length)
		If (Length($sortBy_t)>0)
			$sortBy_t:=($sortBy_t+", ")
		End if
		$sortBy_t:=($sortBy_t+$columns_c[$index_i-1].fo_field+Choose($number_i<0; " desc"; " asc"))
	Else
		Fnd_Gen_BugAlert("Fnd_Slct_Sort"; "There is no column "+String($index_i)+": the window has "+String($columns_c.length)+".")
	End if
End for each
