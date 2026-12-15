//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_FitColumns ({$inState_o : Object})

// Sets each column of the Select list to the width its contents need, from its header
//   and the rows of the first three screens, as Fnd_Out_FitColumns does for a list
//   window: the list scrolls a page at a time while it measures, then returns to where
//   it was. A column is never narrower than its title nor wider than two-fifths of the
//   list; picture columns keep their width; the last column fills the list as usual.
//   Cmd-Option-R in the Select dialog. Runs in the Select form, and finishes in later
//   steps.

// Access: Private

// Parameters:
//   $inState_o : Object : The measuring so far, when it posts itself the next step (optional)

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-15
// ----------------------------------------------------

#DECLARE($inState_o : Object)

var $state_o; $column_o : Object
var $name_t : Text
var $i; $best_i; $height_i; $rowsPerPage_i; $nextRow_i; $topRow_i; $leftColumn_i : Integer
var $left_i; $top_i; $right_i; $bottom_i; $cap_i : Integer

ARRAY TEXT($columnNames_at; 0)
ARRAY TEXT($headerNames_at; 0)
ARRAY POINTER($columnVars_aptr; 0)
ARRAY POINTER($headerVars_aptr; 0)
ARRAY BOOLEAN($visible_ab; 0)
ARRAY POINTER($styles_aptr; 0)

$state_o:=$inState_o
If ($state_o=Null)  // The first step
	OBJECT GET SCROLL POSITION(*; "Fnd_Slct_List"; $topRow_i; $leftColumn_i)
	$state_o:=New object(\
		"pages"; 3; \
		"page"; 0; \
		"topRow"; Choose($topRow_i>0; $topRow_i; 1); \
		"cells"; New object; \
		"headers"; New object)
End if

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
		CALL FORM(Current form window; "Fnd_Slct_FitColumns"; $state_o)

	Else
		OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; $state_o.topRow; *)
		$cap_i:=(($right_i-$left_i)*2)\5
		For each ($column_o; Form.columns)
			$name_t:=Fnd_Grid_ColumnName(""; $column_o.fo_field; "Fnd_Slct_List")
			If (($state_o.cells[$name_t]#Null) & (Num($column_o.fo_type)#Is picture))
				$column_o.fo_width:=Fnd_Grid_FitColumnsWidth(Num($state_o.cells[$name_t]); Num($state_o.headers[$name_t]); $cap_i)
			End if
		End for each
		Fnd_Slct_FillLastColumn
	End if
End if
