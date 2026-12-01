//%attributes = {"invisible":true,"shared":true,"folder":"Fnd_Out","lang":"en"}
// ----------------------------------------------------
// Project Method: Fnd_Out_EditSelection ($selected_es)

// Opens each record of the entity selection for editing, one after another, in a new
//   process of its own. Does nothing when the selection is Null or empty.

// Access: Shared

// Parameters:
//   $selected_es : Object : The entity selection whose records are to be edited

// Returns: Nothing

// Created by Wayne Stewart (Claude) on 2026-10-21
// ----------------------------------------------------

#DECLARE($selected_es : Object)

var $dataClass_o; $info_o : Object
var $keys_c : Collection
var $tableNumber_i; $processNumber_i; $listWindow_i : Integer

If ($selected_es#Null) && ($selected_es.length>0)
	$dataClass_o:=$selected_es.getDataClass()
	$info_o:=$dataClass_o.getInfo()
	$keys_c:=$selected_es.extract($info_o.primaryKey)
	$tableNumber_i:=$info_o.tableNumber
	
	// The list's window, so each record's window can tell the list about its saves (Fnd_IO_NotifyList).
	If ((Form#Null) && (Form.listData#Null))
		$listWindow_i:=Current form window
	End if

	// The * makes the process unique: asking again brings the running one to the front.
	$processNumber_i:=New process("Fnd_Out_EditSelectionProc"; Fnd_Gen_DefaultStackSize; "Edit Records "+Table name($tableNumber_i); $tableNumber_i; $keys_c; $listWindow_i; *)
	BRING TO FRONT($processNumber_i)
End if 
