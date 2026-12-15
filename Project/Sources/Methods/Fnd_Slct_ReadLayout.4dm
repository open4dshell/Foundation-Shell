//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_ReadLayout ($resized_t : Text)

// Copies the Select listbox's column order, and the width of the column the user has
//   just resized, into the dialog's column definitions, then lays the columns out again.
//   A width the user sets is remembered for this chooser: see Fnd_Slct_Dialog. Runs in
//   the Select form.

// Access: Private

// Parameters:
//   $resized_t : Text : The object name of the column just resized, or empty

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($resized_t : Text)

var $i : Integer
var $column_o : Object
var $ordered_c : Collection

ARRAY TEXT($columnNames_at; 0)
ARRAY TEXT($headerNames_at; 0)
ARRAY POINTER($columnVars_aptr; 0)
ARRAY POINTER($headerVars_aptr; 0)
ARRAY BOOLEAN($visible_ab; 0)
ARRAY POINTER($styles_aptr; 0)

LISTBOX GET ARRAYS(*; "Fnd_Slct_List"; $columnNames_at; $headerNames_at; $columnVars_aptr; $headerVars_aptr; $visible_ab; $styles_aptr)
$ordered_c:=New collection

For ($i; 1; Size of array($columnNames_at))
	For each ($column_o; Form.columns)
		If (Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List")=$columnNames_at{$i})
			If ($columnNames_at{$i}=$resized_t)  // Not the others: the last may be stretched
				$column_o.fo_width:=LISTBOX Get column width(*; $resized_t)
				Form.keepColumns:=True
			End if
			$ordered_c.push($column_o)
		End if
	End for each
End for

If ($ordered_c.length=Form.columns.length)  // Every column accounted for
	Form.columns:=$ordered_c
	Fnd_Slct_FillLastColumn
End if
