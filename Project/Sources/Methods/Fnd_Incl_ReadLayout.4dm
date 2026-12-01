//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_ReadLayout ($list_t : Text {; $resized_t : Text})

// Copies an included listbox's column order, and the width of the column the user has
//   just resized, into the list's column definitions, so the next record's listbox is
//   built the same way. Then lays the columns out again, and saves the layout for the
//   next session (Fnd_Incl_LayoutSave).

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $resized_t : Text : The object name of the column just resized (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-29
// ----------------------------------------------------

#DECLARE($list_t : Text; $resized_t : Text)

var $i : Integer
var $state_o; $column_o : Object
var $ordered_c : Collection

ARRAY TEXT($columnNames_at; 0)
ARRAY TEXT($headerNames_at; 0)
ARRAY POINTER($columnVars_aptr; 0)
ARRAY POINTER($headerVars_aptr; 0)
ARRAY BOOLEAN($visible_ab; 0)
ARRAY POINTER($styles_aptr; 0)

$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	LISTBOX GET ARRAYS(*; "List"; $columnNames_at; $headerNames_at; $columnVars_aptr; $headerVars_aptr; $visible_ab; $styles_aptr)
	$ordered_c:=New collection

	For ($i; 1; Size of array($columnNames_at))
		For each ($column_o; $state_o.columns)
			If (Fnd_Incl_ColumnName($list_t; $column_o.fo_field)=$columnNames_at{$i})
				If ($columnNames_at{$i}=$resized_t)  // Not the others: the last may be stretched
					$column_o.fo_width:=LISTBOX Get column width(*; $resized_t)
				End if
				$ordered_c.push($column_o)
			End if
		End for each
	End for

	If ($ordered_c.length=$state_o.columns.length)  // Every column accounted for
		$state_o.columns:=$ordered_c
		Fnd_Incl_FillLastColumn($list_t)
		Fnd_Incl_LayoutSave($list_t)  // For the next session on this machine
	End if
End if
