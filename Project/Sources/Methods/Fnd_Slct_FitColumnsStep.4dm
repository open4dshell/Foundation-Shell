//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_FitColumnsStep ($state_o : Object)

// One step of Fnd_Slct_FitColumns, in the Select form: measures the rows on screen,
//   then either scrolls a page and posts the next step, or scrolls back and sets the
//   widths. As the dialog opens, it then reveals the list. Any later fit is one the user
//   asked for: its widths are remembered, and the window goes back to being sized from them.

// Access: Private

// Parameters:
//   $state_o : Object : pages, page, topRow, and the best widths so far by column name, cells and headers

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// Wayne Stewart (Claude), 2026-12-15 - A column stops at 250 pixels, not two-fifths of the list; reveals the list after the first fit
// ----------------------------------------------------

#DECLARE($state_o : Object)

var $column_o : Object
var $name_t : Text
var $i; $best_i; $height_i; $rowsPerPage_i; $nextRow_i : Integer
var $left_i; $top_i; $right_i; $bottom_i; $cap_i : Integer

ARRAY TEXT($columnNames_at; 0)
ARRAY TEXT($headerNames_at; 0)
ARRAY POINTER($columnVars_aptr; 0)
ARRAY POINTER($headerVars_aptr; 0)
ARRAY BOOLEAN($visible_ab; 0)
ARRAY POINTER($styles_aptr; 0)

If (Form.columns#Null)
	LISTBOX GET ARRAYS(*; "Fnd_Slct_List"; $columnNames_at; $headerNames_at; $columnVars_aptr; $headerVars_aptr; $visible_ab; $styles_aptr)

	// Only the rows on screen count towards a column's best size
	For ($i; 1; Size of array($columnNames_at))
		$name_t:=$columnNames_at{$i}
		OBJECT GET BEST SIZE(*; $name_t; $best_i; $height_i)
		If ($best_i>Num($state_o.cells[$name_t]))
			$state_o.cells[$name_t]:=$best_i
		End if
		If ($state_o.headers[$name_t]=Null)
			OBJECT GET BEST SIZE(*; $headerNames_at{$i}; $best_i; $height_i)
			$state_o.headers[$name_t]:=$best_i
		End if
	End for

	OBJECT GET COORDINATES(*; "Fnd_Slct_List"; $left_i; $top_i; $right_i; $bottom_i)
	$rowsPerPage_i:=($bottom_i-$top_i-LISTBOX Get headers height(*; "Fnd_Slct_List"))\LISTBOX Get rows height(*; "Fnd_Slct_List")
	$state_o.page:=$state_o.page+1
	$nextRow_i:=$state_o.topRow+($rowsPerPage_i*$state_o.page)

	If (($state_o.page<$state_o.pages) & ($rowsPerPage_i>0) & ($nextRow_i<=Form.records.length))
		// The next page is measured once 4D has drawn it, so in a later step
		OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; $nextRow_i; *)
		CALL FORM(Current form window; "Fnd_Slct_FitColumnsStep"; $state_o)

	Else
		OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; $state_o.topRow; *)
		$cap_i:=250  // Fixed: a share of the list would grow as the remembered window does
		For each ($column_o; Form.columns)
			$name_t:=Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List")
			If (($state_o.cells[$name_t]#Null) & (Num($column_o.fo_type)#Is picture))
				$column_o.fo_width:=Fnd_Grid_FitColumnsWidth(Num($state_o.cells[$name_t]); Num($state_o.headers[$name_t]); $cap_i)
			End if
		End for each
		Fnd_Slct_FillLastColumn

		If (Not(Bool(Form.fitted)))  // The fit made as the dialog opens
			Fnd_Slct_Reveal
		Else  // Cmd-Option-R
			Form.keepColumns:=True
			Form.refitted:=True
			Form.userResized:=False  // Unless the window is resized again after this
		End if
	End if
End if
