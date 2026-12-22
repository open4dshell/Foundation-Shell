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
// Wayne Stewart (Claude), 2026-12-21 - Does nothing when neither the order nor a width the user
//   chose has changed
// ----------------------------------------------------

#DECLARE($list_t : Text; $resized_t : Text)

var $i; $width_i : Integer
var $state_o; $column_o : Object
var $ordered_c : Collection
var $changed_b : Boolean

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
			If (Fnd_Grid_ColumnName($list_t; $column_o.fo_field)=$columnNames_at{$i})
				If ($columnNames_at{$i}=$resized_t)  // Not the others: the last may be stretched
					$width_i:=LISTBOX Get column width(*; $resized_t)
					// Still the width Fnd_Incl_FillLastColumn set: its own event, perhaps arriving late, so
					//   neither a stretched last column nor a loop of layouts comes of it
					If ($state_o.setWidths=Null)
						$changed_b:=($width_i#$column_o.fo_width)
					Else
						$changed_b:=($width_i#Num($state_o.setWidths[$resized_t]))
					End if
					If ($changed_b)
						$column_o.fo_width:=$width_i
					End if
				End if
				$ordered_c.push($column_o)
			End if
		End for each
	End for

	If ($ordered_c.length=$state_o.columns.length)  // Every column accounted for
		For ($i; 0; $ordered_c.length-1)
			If (String($ordered_c[$i].fo_field)#String($state_o.columns[$i].fo_field))  // A column moved
				$changed_b:=True
			End if
		End for
	End if

	If ($changed_b & ($ordered_c.length=$state_o.columns.length))
		$state_o.columns:=$ordered_c
		Fnd_Incl_FillLastColumn($list_t)
		Fnd_Incl_LayoutSave($list_t)  // For the next session on this machine
	End if
End if
