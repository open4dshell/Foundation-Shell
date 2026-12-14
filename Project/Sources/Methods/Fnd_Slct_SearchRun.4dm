//%attributes = {"invisible":true,"folder":"Fnd_Slct","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Slct_SearchRun ($text_t : Text)

// What the user has typed in the Select window's search box: the rows are narrowed
//   to those with the text anywhere in any text column, and the first is highlighted.
//   Empty text shows every row again. Runs in the Select form.

// Access: Private

// Parameters:
//   $text_t : Text : The text in the box

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-12-14
// ----------------------------------------------------

#DECLARE($text_t : Text)

Form.searchText:=$text_t
Fnd_Slct_Refresh

If (($text_t#"") && (Form.records.length>0))
	LISTBOX SELECT ROW(*; "Fnd_Slct_List"; 1; lk replace selection)
	OBJECT SET SCROLL POSITION(*; "Fnd_Slct_List"; 1)
	Form.currentItem:=Form.records[0]
	Fnd_Slct_UpdateButtons
End if

// The clear button shows while there is text; on Windows it takes the magnifier's place
OBJECT SET VISIBLE(*; "Fnd_Slct_SearchClear_"+Choose(Is macOS; "mac"; "win"); ($text_t#""))
If (Not(Is macOS))
	OBJECT SET VISIBLE(*; "Fnd_Slct_SearchIcon_win"; ($text_t=""))
End if
