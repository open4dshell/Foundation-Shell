//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_TypeAhead ($character_t : Text)

// A key typed while the Select list has the focus, from one of the form's off-form
//   type-ahead buttons. The keys typed in quick succession are matched against the
//   start of the sorted column (the first column before any sort), and the first
//   matching row is highlighted and scrolled into view. Without a match for every key
//   typed so far, fewer are tried. A second's pause starts again.

// Access: Private

// Parameters:
//   $character_t : Text : The key typed

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($character_t : Text)

var $field_t; $typed_t : Text
var $row_i; $i : Integer
var $values_c : Collection

Form.typeAhead:=String(Form.typeAhead)+$character_t

If (Form.columns.length>0)
	If (Form.sortBy#"")
		$field_t:=Substring(Form.sortBy; 1; Position(" "; Form.sortBy)-1)  // "field asc" or "field desc"
	Else
		$field_t:=Form.columns[0].fo_field
	End if

	$values_c:=Form.records.extract($field_t; ck keep null)  // Without it a Null is dropped and every row after it shifts
	$typed_t:=Form.typeAhead

	While (($row_i=0) & (Length($typed_t)>0))
		For ($i; 1; $values_c.length)
			If (($row_i=0) && (Compare strings(Substring(String($values_c[$i-1]); 1; Length($typed_t)); $typed_t; sk case insensitive+sk diacritic insensitive)=0))
				$row_i:=$i
			End if
		End for
		$typed_t:=Substring($typed_t; 1; Length($typed_t)-1)  // No match: try fewer keys
	End while
End if

If ($row_i>0)
	LISTBOX SELECT ROW(*; "Fnd_Slct_List"; $row_i; lk replace selection)
	OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; $row_i)
	Form.currentItem:=Form.records[$row_i-1]
	Fnd_Slct_UpdateButtons
End if

SET TIMER(60)
