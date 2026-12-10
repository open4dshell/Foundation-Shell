//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_SearchRun (searchText)

// Searches the whole table of the output list for the text and displays the
//   result; empty text shows every record. Runs in the context of the list's
//   own form, so the search box calls it through CALL FORM. Does nothing when
//   the text is the same as in the previous search.
// Fnd_Hook_Out_Search, if the host has it, is tried first, empty text included
//   (so a host can keep its own filter when the box is cleared); when it returns
//   Null the fields declared by Fnd_Hook_Out_SearchFields are searched, or every
//   record is shown for empty text.

// Access: Shared

// Parameters:
//   $searchText_t : Text : The text typed in the search box

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-11-04
// Wayne Stewart, 2026-12-11 - empty text goes to Fnd_Hook_Out_Search too
// ----------------------------------------------------

#DECLARE($searchText_t : Text)

var $dataClass_o; $result_o; $hookResult_o : Object
var $text_t : Text
var $table_ptr : Pointer

Fnd_Out_Init

$text_t:=Fnd_Text_Trim($searchText_t)

If (Form.listData#Null)
	// Compare strings: = and # would treat an @ typed by the user as a wildcard
	If (Compare strings($text_t; String(Form.searchPrevious); sk char codes)#0)
		Form.searchPrevious:=$text_t
		
		// The list's own table, not Fnd.out.currentTable or Fnd_Gen_CurrentTable, which may belong to another window
		$dataClass_o:=Form.listData.getDataClass()
		
		If (Fnd_Shell_DoesMethodExist("Fnd_Hook_Out_Search")=1)
			$table_ptr:=Table($dataClass_o.getInfo().tableNumber)
			EXECUTE METHOD("Fnd_Hook_Out_Search"; $hookResult_o; $table_ptr; $text_t)
			$result_o:=$hookResult_o
		End if
		If ($result_o=Null)
			If ($text_t="")
				$result_o:=$dataClass_o.all()
			Else
				$result_o:=Fnd_Out_SearchQuery($dataClass_o; $text_t)
			End if
		End if
		
		Form.listData:=$result_o.copy()
		Fnd_Out_Update  // The classic selection is left alone: each command that needs it calls Fnd_Out_SynchroniseSelection first
		Fnd_Menu_MenuBar  // Update the items that are enabled/disabled.
	End if 
End if 
