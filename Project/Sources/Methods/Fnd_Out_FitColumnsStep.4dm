//%attributes = {"invisible":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_FitColumnsStep ($inState_o : Object)
// One step of Fnd_Out_FitColumns, in the list window's own form: measures the
//   rows on screen, then either scrolls a page and posts the next step, or
//   scrolls back and sets the widths.
// Access: Private
// Parameters:
//   $inState_o : Object : pages, page, topRow, and the best widths so far by
//               column name, cells and headers
// Returns: Nothing
// Created by Wayne Stewart on 2026-12-10
// ----------------------------------------------------

#DECLARE($inState_o : Object)

var $state_o; $definition_o : Object
var $listBoxName_t; $name_t : Text
var $column_i; $best_i; $height_i; $rowsPerPage_i; $nextRow_i; $rows_i : Integer
var $left_i; $top_i; $right_i; $bottom_i; $cap_i; $width_i : Integer
var $isPicture_b : Boolean

ARRAY TEXT($columnNames_at; 0)
ARRAY TEXT($headerNames_at; 0)
ARRAY POINTER($columnVars_aptr; 0)
ARRAY POINTER($headerVars_aptr; 0)
ARRAY BOOLEAN($visibleColumns_ab; 0)
ARRAY POINTER($styles_aptr; 0)

Fnd_Out_Init

$listBoxName_t:="Fnd_Out_ListBox"
$state_o:=$inState_o

If ((OBJECT Get type(*; $listBoxName_t)#Object type unknown) && ($state_o#Null))
	LISTBOX GET ARRAYS(*; $listBoxName_t; $columnNames_at; $headerNames_at; \
		$columnVars_aptr; $headerVars_aptr; $visibleColumns_ab; $styles_aptr)
	
	// Only the rows on screen count towards a column's best size
	For ($column_i; 1; Size of array($columnNames_at))
		If ($visibleColumns_ab{$column_i})
			$name_t:=$columnNames_at{$column_i}
			OBJECT GET BEST SIZE(*; $name_t; $best_i; $height_i)
			If ($best_i>Num($state_o.cells[$name_t]))
				$state_o.cells[$name_t]:=$best_i
			End if 
			If ($state_o.headers[$name_t]=Null)
				OBJECT GET BEST SIZE(*; $headerNames_at{$column_i}; $best_i; $height_i)
				$state_o.headers[$name_t]:=$best_i
			End if 
		End if 
	End for 
	
	OBJECT GET COORDINATES(*; $listBoxName_t; $left_i; $top_i; $right_i; $bottom_i)
	$rowsPerPage_i:=($bottom_i-$top_i-LISTBOX Get headers height(*; $listBoxName_t))\LISTBOX Get rows height(*; $listBoxName_t)
	$rows_i:=0
	If (Form.listData#Null)
		$rows_i:=Form.listData.length
	End if 
	$state_o.page:=$state_o.page+1
	$nextRow_i:=$state_o.topRow+($rowsPerPage_i*$state_o.page)
	
	If (($state_o.page<$state_o.pages) & ($rowsPerPage_i>0) & ($nextRow_i<=$rows_i))
		// The next page is measured once 4D has drawn it, so in a later step
		OBJECT SET SCROLL POSITION(*; $listBoxName_t; $nextRow_i; *)
		CALL FORM(Current form window; "Fnd_Out_FitColumnsStep"; $state_o)
		
	Else 
		OBJECT SET SCROLL POSITION(*; $listBoxName_t; $state_o.topRow; *)
		$cap_i:=(($right_i-$left_i)*2)\5
		If (Form.columnWidths=Null)
			Form.columnWidths:=New object
		End if 
		For ($column_i; 1; Size of array($columnNames_at))
			$name_t:=$columnNames_at{$column_i}
			If ($visibleColumns_ab{$column_i} && ($state_o.cells[$name_t]#Null))
				$isPicture_b:=False
				For each ($definition_o; Fnd.out.lbox.columns)
					If ((Fnd_Grid_ColumnObjectName($definition_o.fo_field)+"_Col")=$name_t)
						$isPicture_b:=(Num($definition_o.fo_type)=Is picture)
					End if 
				End for each 
				If (Not($isPicture_b))
					$width_i:=Fnd_Grid_FitColumnsWidth(Num($state_o.cells[$name_t]); Num($state_o.headers[$name_t]); $cap_i)
					LISTBOX SET COLUMN WIDTH(*; $name_t; $width_i)
					Form.columnWidths[$name_t]:=$width_i  // Its own width, saved with the list as a dragged one is
				End if 
			End if 
		End for 
		Fnd_Out_FillLastColumn
	End if 
End if 
