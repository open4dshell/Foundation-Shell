//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_IO","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_IO_GetWindowTitle ({->table{; record number}}) -> Text

// Returns the suggested title for the current window for input forms.

// Access: Private

// Parameters:
//   $inTable_ptr : Pointer : The table (optional)
//   $inRecordNumber_i : Longint : The record number (optional)

// Returns: 
//   $suggestedTitle_t : Text : Suggested title

// Created by Dave Batton on May 2, 2003
// Modified by Dave Batton on Sep 22, 2004
//   Added a space after the window title so we can check for it in
//   the Fnd_IO_InputFormMethod method.
// [1] Added by: John Craig (12/14/09)
// Wayne Stewart (Claude) 2026-08-01 -> 2026-12-01 - Prepare Foundation 6 release
// ----------------------------------------------------

#DECLARE($inTable_ptr : Pointer; $inRecordNumber_i : Integer)->$suggestedTitle_t : Text

var $title_t; $tableName_t : Text
var $table_ptr : Pointer
var $recordNumber_i : Integer

If (Count parameters>=1)
	$table_ptr:=$inTable_ptr
Else 
	$table_ptr:=Fnd_Gen_CurrentTable
End if 

If (Count parameters>=2)
	$recordNumber_i:=$inRecordNumber_i
Else 
	$recordNumber_i:=Record number($table_ptr->)
End if 

Fnd_IO_Init  // ### DB050407 - Since this is a Private method, I think this can be removed.

$tableName_t:=Fnd_VS_TableName($table_ptr)

Case of 
	: ($recordNumber_i=No current record)
		$title_t:=Fnd_Loc_GetString("Fnd_IO"; "WindowTitleNoRecord"; $tableName_t)
		
	: ($recordNumber_i=New record)
		$title_t:=Fnd_Loc_GetString("Fnd_IO"; "WindowTitleNewRecord"; $tableName_t)
		
	Else 
		
		If (Locked($table_ptr->))  // [1]
			$title_t:=Fnd_Loc_GetString("Fnd_IO"; "WindowTitleRecord"; $tableName_t; String($recordNumber_i)+" (Locked)")  // [1]
		Else   // [1]
			$title_t:=Fnd_Loc_GetString("Fnd_IO"; "WindowTitleRecord"; $tableName_t; String($recordNumber_i))
		End if   // [1]
End case 

$suggestedTitle_t:=$title_t+" "  // DB040922 - Added the space so we can check for it in Fnd_IO_InputFormMethod
