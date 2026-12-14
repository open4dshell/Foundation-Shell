//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_TypeAhead ($text_t : Text)

// What the user has typed in the Select window's box. Where searching is allowed the
//   rows are narrowed to those containing the text in the first text column, and the first
//   is highlighted; otherwise the first row whose first column starts with the text is
//   highlighted and scrolled into view. Empty text shows every row again, or leaves the
//   highlight where it is. Runs in the Select form.

// Access: Private

// Parameters:
//   $text_t : Text : The text in the box

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($text_t : Text)

var $field_t : Text
var $row_i; $i : Integer
var $values_c : Collection

Form.searchText:=$text_t

If (Bool(Form.allowSearch))
	Fnd_Slct_Refresh
	If (($text_t#"") && (Form.records.length>0))
		$row_i:=1
	End if

Else
	If (($text_t#"") && (Form.columns.length>0))
		$field_t:=Form.columns[0].fo_field
		$values_c:=Form.records.extract($field_t)
		For ($i; 1; $values_c.length)
			If (($row_i=0) && (Compare strings(Substring(String($values_c[$i-1]); 1; Length($text_t)); $text_t; sk case insensitive+sk diacritic insensitive)=0))
				$row_i:=$i
			End if
		End for
	End if
End if

If ($row_i>0)
	LISTBOX SELECT ROW(*; "Fnd_Slct_List"; $row_i; lk replace selection)
	OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; $row_i)
	Form.currentItem:=Form.records[$row_i-1]
	Fnd_Slct_UpdateButtons
End if
