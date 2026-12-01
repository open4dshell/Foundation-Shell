//%attributes = {"invisible":true,"folder":"Fnd_Incl","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Incl_FilterShow ($list_t : Text; $columnName_t : Text)

// What an Option-click (Alt-click on Windows) on an included list's column header does.
//   Shows the filter panel over that column, empty, with the column type's default
//   operator. On the column the panel is already showing over, clears the filter and
//   hides it instead. Moving it to another column clears the filter it held.

// Does nothing for a column the filter does not offer (time, picture, a formula). Runs in
//   the list's subform, whose own objects the panel is, drawn above its listbox.

// Access: Private

// Parameters:
//   $list_t : Text : The list's name: its subform container's object name
//   $columnName_t : Text : The clicked column's object name

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-30
// ----------------------------------------------------

#DECLARE($list_t : Text; $columnName_t : Text)

var $header_t; $entry_t; $operator_t : Text
var $left_i; $top_i; $right_i; $bottom_i; $listLeft_i; $listTop_i; $listRight_i; $listBottom_i : Integer
var $panelLeft_i; $panelTop_i; $panelWidth_i; $panelHeight_i; $closeLeft_i; $operatorLeft_i; $entryLeft_i; $entryRight_i : Integer
var $state_o; $column_o; $candidate_o : Object
var $same_b : Boolean

$state_o:=Fnd_Incl_List($list_t)

If ($state_o#Null)
	For each ($candidate_o; $state_o.columns)
		If (Fnd_Incl_ColumnName($list_t; $candidate_o.fo_field)=$columnName_t)
			$column_o:=$candidate_o
		End if
	End for each

	If ($state_o.filter#Null)
		$same_b:=($state_o.filter.column=$columnName_t)
	End if

	Fnd_Incl_FilterHide($list_t)  // Whatever it showed before, cleared

	Case of
		: ($same_b)  // Option-click on the same header: it stays hidden
		: ($column_o=Null)
		: ($column_o.fo_field="Formula:@")
		: (Fnd_Incl_FilterOperators($column_o.fo_type).length=0)

		Else
			$operator_t:=Fnd_Incl_FilterOperators($column_o.fo_type)[0]
			$state_o.filter:=New object("column"; $columnName_t; "field"; $column_o.fo_field; "type"; $column_o.fo_type; "operator"; $operator_t; "value"; Null)

			Case of
				: ($column_o.fo_type=Is boolean)
					$entry_t:=""
				: ($column_o.fo_type=Is date)
					$entry_t:="Filter_Date"
				: (($column_o.fo_type=Is alpha field) | ($column_o.fo_type=Is text))
					$entry_t:="Filter_Text"
				Else
					$entry_t:="Filter_Num"
			End case

			// Over the column's header, as wide as the column or wide enough to use, kept inside the list
			$header_t:=Substring($columnName_t; 1; Length($columnName_t)-Length("_Col"))+"_Hdr"
			OBJECT GET COORDINATES(*; $header_t; $left_i; $top_i; $right_i; $bottom_i)
			OBJECT GET COORDINATES(*; "List"; $listLeft_i; $listTop_i; $listRight_i; $listBottom_i)

			$panelHeight_i:=26
			$panelWidth_i:=$right_i-$left_i
			If ($panelWidth_i<240)
				$panelWidth_i:=240
			End if
			If ($panelWidth_i>($listRight_i-$listLeft_i))
				$panelWidth_i:=$listRight_i-$listLeft_i
			End if
			$panelLeft_i:=$left_i
			If (($panelLeft_i+$panelWidth_i)>$listRight_i)
				$panelLeft_i:=$listRight_i-$panelWidth_i
			End if
			$panelTop_i:=$top_i+(($bottom_i-$top_i-$panelHeight_i)\2)

			// The close glyph on the left on macOS, on the right on Windows
			If (Is macOS)
				$closeLeft_i:=$panelLeft_i+4
				$operatorLeft_i:=$closeLeft_i+22
			Else
				$closeLeft_i:=$panelLeft_i+$panelWidth_i-4-18
				$operatorLeft_i:=$panelLeft_i+4
			End if
			$entryLeft_i:=$operatorLeft_i+100+4
			$entryRight_i:=Choose(Is macOS; $panelLeft_i+$panelWidth_i-6; $closeLeft_i-4)

			OBJECT SET COORDINATES(*; "Filter_Back"; $panelLeft_i; $panelTop_i; $panelLeft_i+$panelWidth_i; $panelTop_i+$panelHeight_i)
			OBJECT SET VALUE("Filter_Back"; Fnd_Incl_FilterBackdrop($panelWidth_i; $panelHeight_i; (FORM Get color scheme="dark")))
			OBJECT SET COORDINATES(*; "Filter_Op"; $operatorLeft_i; $panelTop_i+3; $operatorLeft_i+100; $panelTop_i+3+19)
			OBJECT SET TITLE(*; "Filter_Op"; Fnd_Incl_FilterLabel($operator_t)+" ▾")
			OBJECT SET COORDINATES(*; "Filter_Close"; $closeLeft_i; $panelTop_i+4; $closeLeft_i+18; $panelTop_i+4+18)

			OBJECT SET VISIBLE(*; "Filter_Back"; True)
			OBJECT SET VISIBLE(*; "Filter_Op"; True)
			OBJECT SET VISIBLE(*; "Filter_Close"; True)

			If ($entry_t#"")
				OBJECT SET COORDINATES(*; $entry_t; $entryLeft_i; $panelTop_i+4; $entryRight_i; $panelTop_i+4+17)
				OBJECT SET VISIBLE(*; $entry_t; True)
				GOTO OBJECT(*; $entry_t)
			End if
	End case
End if
